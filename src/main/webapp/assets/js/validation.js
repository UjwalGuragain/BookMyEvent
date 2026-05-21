/* ============================================================
   BookMyEvent — validation.js
   Client-side form validation helpers
   ============================================================ */

function validateRegister() {
    var fullName        = document.getElementById('fullName');
    var email           = document.getElementById('email');
    var phone           = document.getElementById('phone');
    var password        = document.getElementById('password');
    var confirmPassword = document.getElementById('confirmPassword');

    clearErrors();

    var valid = true;

    if (!fullName || fullName.value.trim() === '') {
        showError(fullName, 'Full name is required.');
        valid = false;
    }

    if (!email || !isValidEmail(email.value.trim())) {
        showError(email, 'Please enter a valid email address.');
        valid = false;
    }

    if (!phone || !isValidPhone(phone.value.trim())) {
        showError(phone, 'Phone number must be exactly 10 digits.');
        valid = false;
    }

    if (!password || password.value.length < 6) {
        showError(password, 'Password must be at least 6 characters.');
        valid = false;
    }

    if (!confirmPassword || confirmPassword.value !== password.value) {
        showError(confirmPassword, 'Passwords do not match.');
        valid = false;
    }

    return valid;
}

function validateLogin() {
    var email    = document.getElementById('email');
    var password = document.getElementById('password');

    clearErrors();
    var valid = true;

    if (!email || !isValidEmail(email.value.trim())) {
        showError(email, 'Please enter a valid email address.');
        valid = false;
    }

    if (!password || password.value.trim() === '') {
        showError(password, 'Password is required.');
        valid = false;
    }

    return valid;
}

function validateEventForm() {
    var title       = document.getElementById('title');
    var eventDate   = document.getElementById('eventDate');
    var eventTime   = document.getElementById('eventTime');
    var ticketPrice = document.getElementById('ticketPrice');
    var totalSeats  = document.getElementById('totalSeats');
    var location    = document.getElementById('location');

    clearErrors();
    var valid = true;

    if (!title || title.value.trim() === '') {
        showError(title, 'Event title is required.');
        valid = false;
    }

    if (!eventDate || eventDate.value === '') {
        showError(eventDate, 'Event date is required.');
        valid = false;
    }

    if (!eventTime || eventTime.value === '') {
        showError(eventTime, 'Event time is required.');
        valid = false;
    }

    if (!location || location.value.trim() === '') {
        showError(location, 'Location is required.');
        valid = false;
    }

    if (!ticketPrice || isNaN(ticketPrice.value) || parseFloat(ticketPrice.value) <= 0) {
        showError(ticketPrice, 'Ticket price must be greater than 0.');
        valid = false;
    }

    if (!totalSeats || isNaN(totalSeats.value) || parseInt(totalSeats.value) <= 0) {
        showError(totalSeats, 'Total seats must be greater than 0.');
        valid = false;
    }

    return valid;
}

function validateBookingForm() {
    var numberOfTickets = document.getElementById('numberOfTickets');
    clearErrors();
    if (!numberOfTickets || parseInt(numberOfTickets.value) < 1) {
        showError(numberOfTickets, 'Please select at least 1 ticket.');
        return false;
    }
    return true;
}

function validateProfileForm() {
    var fullName = document.getElementById('fullName');
    var phone    = document.getElementById('phone');

    clearErrors();
    var valid = true;

    if (!fullName || fullName.value.trim() === '') {
        showError(fullName, 'Full name is required.');
        valid = false;
    }

    if (!phone || !isValidPhone(phone.value.trim())) {
        showError(phone, 'Phone number must be exactly 10 digits.');
        valid = false;
    }

    return valid;
}

function validatePasswordForm() {
    var current  = document.getElementById('currentPassword');
    var newPass  = document.getElementById('newPassword');
    var confirm  = document.getElementById('confirmPassword');

    clearErrors();
    var valid = true;

    if (!current || current.value.trim() === '') {
        showError(current, 'Current password is required.');
        valid = false;
    }

    if (!newPass || newPass.value.length < 6) {
        showError(newPass, 'New password must be at least 6 characters.');
        valid = false;
    }

    if (!confirm || confirm.value !== newPass.value) {
        showError(confirm, 'Passwords do not match.');
        valid = false;
    }

    return valid;
}

/* --- Helpers --- */
function isValidEmail(email) {
    return /^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$/.test(email);
}

function isValidPhone(phone) {
    return /^[0-9]{10}$/.test(phone);
}

function showError(inputEl, message) {
    if (!inputEl) return;
    inputEl.style.borderColor = 'var(--danger)';
    var existing = inputEl.parentNode.querySelector('.field-error');
    if (!existing) {
        var err = document.createElement('span');
        err.className = 'field-error';
        err.style.cssText = 'color:var(--danger);font-size:.8rem;margin-top:4px;display:block;';
        err.textContent = message;
        inputEl.parentNode.appendChild(err);
    }
}

function clearErrors() {
    document.querySelectorAll('.field-error').forEach(function (el) { el.remove(); });
    document.querySelectorAll('input, select, textarea').forEach(function (el) {
        el.style.borderColor = '';
    });
}