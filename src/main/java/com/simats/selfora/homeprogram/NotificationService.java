package com.simats.selfora.homeprogram;

import com.simats.selfora.dto.NotificationDtos;
import com.simats.selfora.entity.ProgrammeNotification;
import com.simats.selfora.entity.User;
import com.simats.selfora.exception.ResourceNotFoundException;
import com.simats.selfora.repository.ProgrammeNotificationRepository;
import com.simats.selfora.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class NotificationService {

    @Autowired
    private ProgrammeNotificationRepository notificationRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void sendNotification(User targetUser, String title, String message, String type, Long referenceId) {
        if (targetUser == null) return;
        ProgrammeNotification notification = ProgrammeNotification.builder()
                .user(targetUser)
                .title(title)
                .message(message)
                .notificationType(type)
                .referenceId(referenceId)
                .isRead(false)
                .build();
        notificationRepository.save(notification);
    }

    /**
     * Resolves all caregivers linked to the child via caregiver_children (plus any transient fallback)
     * and dispatches notifications to each unique caregiver account.
     */
    public void notifyCaregiversForChild(Long childId, String title, String message, String type, Long referenceId) {
        if (childId == null) return;
        Set<Long> caregiverIds = new LinkedHashSet<>();
        try {
            List<Long> linkedIds = jdbcTemplate.queryForList(
                    "SELECT DISTINCT caregiver_id FROM caregiver_children WHERE child_id = ?",
                    Long.class,
                    childId
            );
            if (linkedIds != null) {
                caregiverIds.addAll(linkedIds);
            }
        } catch (Exception ignored) {}

        if (caregiverIds.isEmpty()) return;
        for (User caregiver : userRepository.findAllById(caregiverIds)) {
            if (caregiver.getIsActive() == null || Boolean.TRUE.equals(caregiver.getIsActive())) {
                sendNotification(caregiver, title, message, type, referenceId);
            }
        }
    }

    /**
     * Resolves all therapists linked to the child via therapist_children (and optional primary therapist)
     * and dispatches notifications without duplicates.
     */
    public void notifyTherapistsForChild(Long childId, User primaryTherapist, String title, String message, String type, Long referenceId) {
        Set<Long> therapistIds = new LinkedHashSet<>();
        if (primaryTherapist != null && primaryTherapist.getId() != null) {
            therapistIds.add(primaryTherapist.getId());
        }
        if (childId != null) {
            try {
                List<Long> linkedIds = jdbcTemplate.queryForList(
                        "SELECT DISTINCT therapist_id FROM therapist_children WHERE child_id = ?",
                        Long.class,
                        childId
                );
                if (linkedIds != null) {
                    therapistIds.addAll(linkedIds);
                }
            } catch (Exception ignored) {}
        }
        if (therapistIds.isEmpty()) return;
        for (User therapist : userRepository.findAllById(therapistIds)) {
            if (therapist.getIsActive() == null || Boolean.TRUE.equals(therapist.getIsActive())) {
                sendNotification(therapist, title, message, type, referenceId);
            }
        }
    }

    public static String formatTherapistDisplayName(User therapist) {
        if (therapist == null) return "Your therapist";
        String name = therapist.getFullName();
        if (name == null || name.isBlank()) {
            name = therapist.getUsername();
        }
        if (name == null || name.isBlank()) return "Your therapist";
        String trimmed = name.trim();
        return trimmed.regionMatches(true, 0, "Dr.", 0, 3) ? trimmed : "Dr. " + trimmed;
    }

    public static String formatUserDisplayName(User user, String fallback) {
        if (user == null) return fallback;
        String name = user.getFullName();
        if (name != null && !name.isBlank()) return name.trim();
        String username = user.getUsername();
        return (username != null && !username.isBlank()) ? username.trim() : fallback;
    }

    public List<NotificationDtos.NotificationItemResponse> getNotificationsForCurrentUser() {
        String username = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        List<ProgrammeNotification> list = notificationRepository.findByUserIdOrderByCreatedAtDesc(user.getId());
        return list.stream()
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    public void markAsRead(Long notificationId) {
        String username = SecurityContextHolder.getContext().getAuthentication().getName();
        User currentUser = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        ProgrammeNotification notification = notificationRepository.findById(notificationId)
                .orElseThrow(() -> new ResourceNotFoundException("Notification not found"));

        if (notification.getUser() != null && !notification.getUser().getId().equals(currentUser.getId())) {
            throw new AccessDeniedException("Not authorized to update this notification");
        }

        notification.setIsRead(true);
        notificationRepository.save(notification);
    }

    public void markAllAsReadForCurrentUser() {
        String username = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        List<ProgrammeNotification> unread = notificationRepository.findByUserIdAndIsReadFalseOrderByCreatedAtDesc(user.getId());
        for (ProgrammeNotification n : unread) {
            n.setIsRead(true);
        }
        notificationRepository.saveAll(unread);
    }

    private NotificationDtos.NotificationItemResponse mapToResponse(ProgrammeNotification n) {
        return new NotificationDtos.NotificationItemResponse(
                n.getId(), n.getUser().getId(), n.getTitle(), n.getMessage(), n.getNotificationType(), n.getReferenceId(), n.getIsRead(), n.getCreatedAt()
        );
    }
}
