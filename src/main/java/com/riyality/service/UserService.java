package com.riyality.service;

import java.util.Arrays;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.riyality.entity.Login;
import com.riyality.repository.UserRepository;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public Login getUsernameAndPassword(String username, String password) {
        return userRepository.findByUsernameAndPassword(username, password).orElse(null);
    }

    public List<String> getDashboardFields(String role) {
        if (role.equals("owner")) {
            return Arrays.asList("Dashboard", "Hotel", "Table", "Menucard", "Employee");
        } else if (role.equals("waiter")) {
            return Arrays.asList("Orders", "Menu");
        }
        return Arrays.asList();
    }
}
