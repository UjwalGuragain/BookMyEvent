package com.bookmyevent.controller;

import com.bookmyevent.model.User;
import com.bookmyevent.service.UserService;
import com.bookmyevent.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/user/profile")
public class UserController extends HttpServlet {

    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int userId = SessionUtil.getUser(req).getUserId();
        User user  = userService.getUserById(userId);
        req.setAttribute("user", user);
        req.getRequestDispatcher("/views/user/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String action = req.getParameter("action");
        int userId = SessionUtil.getUser(req).getUserId();

        if ("updateProfile".equals(action)) {
            String fullName = req.getParameter("fullName");
            String phone    = req.getParameter("phone");
            String result   = userService.updateProfile(userId, fullName, phone);
            req.setAttribute("SUCCESS".equals(result) ? "success" : "error",
                    "SUCCESS".equals(result) ? "Profile updated successfully." : result);
        } else if ("changePassword".equals(action)) {
            String current  = req.getParameter("currentPassword");
            String newPass  = req.getParameter("newPassword");
            String confirm  = req.getParameter("confirmPassword");
            String result   = userService.changePassword(userId, current, newPass, confirm);
            req.setAttribute("SUCCESS".equals(result) ? "success" : "error",
                    "SUCCESS".equals(result) ? "Password changed successfully." : result);
        }

        User user = userService.getUserById(userId);
        req.setAttribute("user", user);
        req.getRequestDispatcher("/views/user/profile.jsp").forward(req, resp);
    }
}
