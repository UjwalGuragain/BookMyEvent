package com.bookmyevent.dao;

import com.bookmyevent.model.Category;
import com.bookmyevent.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {

    private static final String[] DEFAULT_CATEGORY_NAMES = new String[] {
            "Corporate Events",
            "Cultural Events",
            "Professional Events",
            "Health and Wellness Events",
            "Educational Events",
            "Entertainment Events",
            "Community Events",
            "Esports Events",
            "Virtual Events"
    };

    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        String sql = "SELECT * FROM categories ORDER BY category_name ASC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                categories.add(new Category(rs.getInt("category_id"), rs.getString("category_name")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (categories.isEmpty()) {
            ensureDefaultCategories();
            return getAllCategories();
        }

        return categories;
    }

    private void ensureDefaultCategories() {
        String existsSql = "SELECT 1 FROM categories WHERE category_name = ?";
        String insertSql = "INSERT INTO categories (category_name) VALUES (?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement existsPs = conn.prepareStatement(existsSql);
             PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
            for (String name : DEFAULT_CATEGORY_NAMES) {
                existsPs.setString(1, name);
                try (ResultSet rs = existsPs.executeQuery()) {
                    if (!rs.next()) {
                        insertPs.setString(1, name);
                        insertPs.executeUpdate();
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
