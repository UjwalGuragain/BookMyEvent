package com.bookmyevent.dao;

import com.bookmyevent.model.Wishlist;
import com.bookmyevent.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WishlistDAO {

    public boolean addToWishlist(int userId, int eventId) {
        String sql = "INSERT INTO wishlist (user_id, event_id) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, eventId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeFromWishlist(int userId, int eventId) {
        String sql = "DELETE FROM wishlist WHERE user_id = ? AND event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, eventId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isInWishlist(int userId, int eventId) {
        String sql = "SELECT COUNT(*) FROM wishlist WHERE user_id = ? AND event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, eventId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Wishlist> getWishlistByUser(int userId) {
        List<Wishlist> list = new ArrayList<>();
        String sql = "SELECT w.*, e.title AS event_title, e.event_date, e.location AS event_location, e.ticket_price FROM wishlist w JOIN events e ON w.event_id = e.event_id WHERE w.user_id = ? ORDER BY w.added_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Wishlist w = new Wishlist();
                w.setWishlistId(rs.getInt("wishlist_id"));
                w.setUserId(rs.getInt("user_id"));
                w.setEventId(rs.getInt("event_id"));
                w.setAddedAt(rs.getTimestamp("added_at"));
                w.setEventTitle(rs.getString("event_title"));
                w.setEventDate(rs.getString("event_date"));
                w.setEventLocation(rs.getString("event_location"));
                w.setTicketPrice(rs.getDouble("ticket_price"));
                list.add(w);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
