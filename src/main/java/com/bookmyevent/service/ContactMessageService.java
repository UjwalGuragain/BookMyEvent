package com.bookmyevent.service;

import com.bookmyevent.dao.ContactMessageDAO;
import com.bookmyevent.model.ContactMessage;

import java.util.List;

public class ContactMessageService {
    
    private final ContactMessageDAO dao = new ContactMessageDAO();

    public String submitMessage(ContactMessage message) {
        if (message.getName() == null || message.getName().trim().isEmpty() ||
            message.getEmail() == null || message.getEmail().trim().isEmpty() ||
            message.getMessage() == null || message.getMessage().trim().isEmpty()) {
            return "Name, email, and message are required fields.";
        }
        
        boolean success = dao.addMessage(message);
        return success ? "SUCCESS" : "Failed to submit your message. Please try again later.";
    }

    public List<ContactMessage> getAllMessages() {
        return dao.getAllMessages();
    }

    public boolean markAsRead(int messageId) {
        return dao.markAsRead(messageId);
    }
}
