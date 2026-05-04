package com.bookmyevent.service;

import com.bookmyevent.dao.UserDAO;
import com.bookmyevent.model.User;
import com.bookmyevent.util.PasswordUtil;
import com.bookmyevent.util.ValidationUtil;

public class AuthService {

    private final UserDAO userDAO = new UserDAO();

    public String register(String fullName, String email, String phone, String password, String confirmPassword) {
        if (ValidationUtil.isNullOrEmpty(fullName))       return "Full name is required.";
        if (!ValidationUtil.isValidEmail(email))          return "Invalid email address.";
        if (!ValidationUtil.isValidPhone(phone))          return "Phone must be 10 digits.";
        if (!ValidationUtil.isValidPassword(password))    return "Password must be at least 6 characters.";
        if (!password.equals(confirmPassword))            return "Passwords do not match.";
        if (userDAO.emailExists(email))                   return "Email is already registered.";
        if (userDAO.phoneExists(phone))                   return "Phone number is already registered.";

        User user = new User();
        user.setFullName(fullName.trim());
        user.setEmail(email.trim().toLowerCase());
        user.setPhone(phone.trim());
        user.setPassword(PasswordUtil.hashPassword(password));

        return userDAO.registerUser(user) ? "SUCCESS" : "Registration failed. Please try again.";
    }

    public User login(String email, String password) {
        if (ValidationUtil.isNullOrEmpty(email) || ValidationUtil.isNullOrEmpty(password)) return null;
        User user = userDAO.getUserByEmail(email.trim().toLowerCase());
        if (user == null) return null;
        if ("BLOCKED".equals(user.getStatus())) return null;
        if (!PasswordUtil.checkPassword(password, user.getPassword())) return null;
        return user;
    }
}
