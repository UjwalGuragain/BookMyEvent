package com.bookmyevent.model;

import java.sql.Timestamp;

public class Admin {

    private int userId;
    private String fullName;
    private String email;
    private String phone;
    private String password;
    private String role;       // Always "ADMIN"
    private String status;     // ACTIVE or BLOCKED
    private Timestamp createdAt;

    public Admin() {}

    public Admin(int userId, String fullName, String email, String phone,
                 String password, String role, String status, Timestamp createdAt) {
        this.userId    = userId;
        this.fullName  = fullName;
        this.email     = email;
        this.phone     = phone;
        this.password  = password;
        this.role      = role;
        this.status    = status;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public int getUserId()                   { return userId; }
    public void setUserId(int userId)        { this.userId = userId; }

    public String getFullName()                      { return fullName; }
    public void setFullName(String fullName)         { this.fullName = fullName; }

    public String getEmail()                 { return email; }
    public void setEmail(String email)       { this.email = email; }

    public String getPhone()                 { return phone; }
    public void setPhone(String phone)       { this.phone = phone; }

    public String getPassword()                      { return password; }
    public void setPassword(String password)         { this.password = password; }

    public String getRole()                  { return role; }
    public void setRole(String role)         { this.role = role; }

    public String getStatus()                { return status; }
    public void setStatus(String status)     { this.status = status; }

    public Timestamp getCreatedAt()                      { return createdAt; }
    public void setCreatedAt(Timestamp createdAt)        { this.createdAt = createdAt; }

    /**
     * Convenience factory: build an Admin from a User object.
     * Useful in AuthService / SessionUtil when the logged-in user has role ADMIN.
     */
    public static Admin fromUser(User user) {
        return new Admin(
                user.getUserId(),
                user.getFullName(),
                user.getEmail(),
                user.getPhone(),
                user.getPassword(),
                user.getRole(),
                user.getStatus(),
                user.getCreatedAt()
        );
    }

    @Override
    public String toString() {
        return "Admin{userId=" + userId + ", fullName='" + fullName + "', email='" + email + "'}";
    }
}
