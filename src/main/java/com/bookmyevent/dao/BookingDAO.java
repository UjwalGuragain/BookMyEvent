package com.bookmyevent.dao;

import com.bookmyevent.model.Booking;
import com.bookmyevent.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
/**
 * DAO (Data Access Object) class for handling booking-related
 * database operations.
 */
public class BookingDAO {

    /**
     * Creates a new booking in the database.
     *
     * @param booking Booking object containing booking details
     * @return generated booking ID if successful, otherwise -1
     */
    public int createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (user_id, event_id, number_of_tickets, total_amount, status) VALUES (?, ?, ?, ?, 'PENDING')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getEventId());
            ps.setInt(3, booking.getNumberOfTickets());
            ps.setDouble(4, booking.getTotalAmount());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) return keys.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean updateStatus(int bookingId, String status) {
        String sql = "UPDATE bookings SET status = ? WHERE booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Booking getBookingById(int bookingId) {
        String sql = "SELECT b.*, e.title AS event_title, e.location AS event_location, e.event_date, u.full_name AS user_full_name, u.email AS user_email FROM bookings b JOIN events e ON b.event_id = e.event_id JOIN users u ON b.user_id = u.user_id WHERE b.booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapBooking(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Booking> getBookingsByUser(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, e.title AS event_title, e.location AS event_location, e.event_date, u.full_name AS user_full_name, u.email AS user_email FROM bookings b JOIN events e ON b.event_id = e.event_id JOIN users u ON b.user_id = u.user_id WHERE b.user_id = ? ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) bookings.add(mapBooking(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, e.title AS event_title, e.location AS event_location, e.event_date, u.full_name AS user_full_name, u.email AS user_email FROM bookings b JOIN events e ON b.event_id = e.event_id JOIN users u ON b.user_id = u.user_id ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) bookings.add(mapBooking(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public boolean hasUserBookedEvent(int userId, int eventId) {
        String sql = "SELECT COUNT(*) FROM bookings WHERE user_id = ? AND event_id = ? AND status = 'CONFIRMED'";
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

    private Booking mapBooking(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setBookingId(rs.getInt("booking_id"));
        b.setUserId(rs.getInt("user_id"));
        b.setEventId(rs.getInt("event_id"));
        b.setNumberOfTickets(rs.getInt("number_of_tickets"));
        b.setTotalAmount(rs.getDouble("total_amount"));
        b.setStatus(rs.getString("status"));
        b.setBookingDate(rs.getTimestamp("booking_date"));
        b.setEventTitle(rs.getString("event_title"));
        b.setEventLocation(rs.getString("event_location"));
        b.setEventDate(rs.getString("event_date"));
        b.setUserFullName(rs.getString("user_full_name"));
        b.setUserEmail(rs.getString("user_email"));
        return b;
    }
}
