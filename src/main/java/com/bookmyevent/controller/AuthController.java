package com.bookmyevent.controller;

import com.bookmyevent.model.User;
import com.bookmyevent.service.AuthService;
import com.bookmyevent.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/auth/*")
public class AuthController extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/login";

        switch (path) {
            case "/login":
                if (SessionUtil.isLoggedIn(req)) {
                    redirectByRole(req, resp);
                    return;
                }
                req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
                break;
            case "/register":
                req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
                break;
            case "/logout":
                SessionUtil.invalidateSession(req);
                resp.sendRedirect(req.getContextPath() + "/auth/login");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/auth/login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/login";

        switch (path) {
            case "/login":
                handleLogin(req, resp);
                break;
            case "/register":
                handleRegister(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/auth/login");
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        User user = authService.login(email, password);
        if (user == null) {
            req.setAttribute("error", "Invalid credentials or your account has been blocked.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
            return;
        }
        SessionUtil.setUser(req, user);
        redirectByRole(req, resp);
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        String fullName        = req.getParameter("fullName");
        String email           = req.getParameter("email");
        String phone           = req.getParameter("phone");
        String password        = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        String result = authService.register(fullName, email, phone, password, confirmPassword);
        if ("SUCCESS".equals(result)) {
            req.setAttribute("success", "Registration successful! Please log in.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", result);
            req.getRequestDispatcher("/views/auth/register.jsp").forward(req, resp);
        }
    }

    private void redirectByRole(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (SessionUtil.isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        } else {
            resp.sendRedirect(req.getContextPath() + "/events/list");
        }
    }
}
