package com.bookmyevent.controller;

import com.bookmyevent.dao.WishlistDAO;
import com.bookmyevent.util.SessionUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/user/wishlist/*")
public class WishlistController extends HttpServlet {

    private final WishlistDAO wishlistDAO = new WishlistDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int userId = SessionUtil.getUser(req).getUserId();
        req.setAttribute("wishlistItems", wishlistDAO.getWishlistByUser(userId));
        req.getRequestDispatcher("/views/user/wishlist.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String action  = req.getParameter("action");
        int userId     = SessionUtil.getUser(req).getUserId();
        int eventId    = Integer.parseInt(req.getParameter("eventId"));

        if ("add".equals(action)) {
            wishlistDAO.addToWishlist(userId, eventId);
        } else if ("remove".equals(action)) {
            wishlistDAO.removeFromWishlist(userId, eventId);
        }
        resp.sendRedirect(req.getContextPath() + "/user/wishlist/list");
    }
}
