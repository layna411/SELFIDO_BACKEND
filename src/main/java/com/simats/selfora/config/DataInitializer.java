package com.simats.selfora.config;

import com.simats.selfora.entity.Role;
import com.simats.selfora.entity.User;
import com.simats.selfora.repository.RoleRepository;
import com.simats.selfora.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.Optional;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Value("${ADMIN_INIT_PASSWORD:password123}")
    private String adminInitPassword;

    @Override
    @Transactional
    public void run(String... args) throws Exception {
        // Ensure core system roles exist
        Role adminRole = roleRepository.findByName("ROLE_SUPER_ADMIN")
                .orElseGet(() -> roleRepository.save(new Role(null, "ROLE_SUPER_ADMIN", "Super Administrator")));

        roleRepository.findByName("ROLE_THERAPIST")
                .orElseGet(() -> roleRepository.save(new Role(null, "ROLE_THERAPIST", "Therapist")));

        roleRepository.findByName("ROLE_CAREGIVER")
                .orElseGet(() -> roleRepository.save(new Role(null, "ROLE_CAREGIVER", "Caregiver")));

        // Seed Super Admin ONLY if it does not already exist (never overwrite an existing password on restart)
        ensureAdminIfMissing("admin", adminInitPassword, "System Administrator", "admin@selfora.org", adminRole);
    }

    private void ensureAdminIfMissing(String username, String rawPassword, String fullName, String email, Role role) {
        Optional<User> existingUser = userRepository.findByUsernameIgnoreCaseOrEmailIgnoreCase(username, email);
        if (existingUser.isEmpty()) {
            User user = new User();
            user.setUsername(username);
            user.setPasswordHash(passwordEncoder.encode(rawPassword));
            user.setFullName(fullName);
            user.setEmail(email);
            user.setPhone("+919999999999");
            user.setIsActive(true);
            user.setMustChangePassword(false);
            user.setRoles(new HashSet<>());
            user.getRoles().add(role);
            userRepository.save(user);
        }
    }
}
