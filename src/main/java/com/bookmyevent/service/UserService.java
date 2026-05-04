package com.bookmyevent.service;

import com.bookmyevent.dao.UserDAO;
import com.bookmyevent.model.User;
import com.bookmyevent.util.PasswordUtil;
import com.bookmyevent.util.ValidationUtil;

import java.util.List;

public class UserService {

    private final UserDAO userDAO = new UserDAO();

    public User getUserById(int userId)        { return userDAO.getUserById(userId); }
    public List<User> getAllUsers()            { return userDAO.getAllUsers(); }

    public String updateProfile(int userId, String fullName, String phone) {
        if (ValidationUtil.isNullOrEmpty(fullName))  return "Full name is required.";
        if (!ValidationUtil.isValidPhone(phone))      return "Phone must be 10 digits.";
        User user = new User();
        user.setUserId(userId);
        user.setFullName(fullName.trim());
        user.setPhone(phone.trim());
        return userDAO.updateProfile(user) ? "SUCCESS" : "Failed to update profile.";
    }

    public String changePassword(int userId, String currentPassword, String newPassword, String confirmPassword) {
        User user = userDAO.getUserById(userId);
        if (user == null)                                      return "User not found.";
        if (!PasswordUtil.checkPassword(currentPassword, user.getPassword())) return "Current password is incorrect.";
        if (!ValidationUtil.isValidPassword(newPassword))     return "New password must be at least 6 characters.";
        if (!newPassword.equals(confirmPassword))             return "Passwords do not match.";
        return userDAO.updatePassword(userId, PasswordUtil.hashPassword(newPassword)) ? "SUCCESS" : "Failed to update password.";
    }

    public boolean blockUser(int userId)    { return userDAO.updateUserStatus(userId, "BLOCKED"); }
    public boolean unblockUser(int userId)  { return userDAO.updateUserStatus(userId, "ACTIVE"); }
}
