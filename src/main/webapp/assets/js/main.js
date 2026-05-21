/* ============================================================
   BookMyEvent — main.js
   General UI interactions, alerts, and helpers
   ============================================================ */

document.addEventListener('DOMContentLoaded', function () {

    /* --- Auto-dismiss alerts after 4s --- */
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity .5s ease';
            alert.style.opacity = '0';
            setTimeout(function () { alert.remove(); }, 500);
        }, 4000);
    });

    /* --- Payment method selection --- */
    const methodOptions = document.querySelectorAll('.payment-method-option');
    methodOptions.forEach(function (opt) {
        opt.addEventListener('click', function () {
            methodOptions.forEach(function (o) { o.classList.remove('selected'); });
            opt.classList.add('selected');
            const radio = opt.querySelector('input[type="radio"]');
            if (radio) radio.checked = true;
        });
    });

    /* --- Confirm delete dialogs --- */
    document.querySelectorAll('[data-confirm]').forEach(function (el) {
        el.addEventListener('click', function (e) {
            const msg = el.getAttribute('data-confirm') || 'Are you sure?';
            if (!confirm(msg)) {
                e.preventDefault();
            }
        });
    });

    /* --- Dynamic seat counter on book ticket page --- */
    const ticketInput = document.getElementById('numberOfTickets');
    const pricePerTicket = document.getElementById('pricePerTicket');
    const totalDisplay = document.getElementById('totalAmount');

    function updateTotal() {
        if (ticketInput && pricePerTicket && totalDisplay) {
            const qty   = parseInt(ticketInput.value) || 0;
            const price = parseFloat(pricePerTicket.value) || 0;
            totalDisplay.textContent = 'NPR ' + (qty * price).toLocaleString('en-IN', {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });
        }
    }
    if (ticketInput) {
        ticketInput.addEventListener('input', updateTotal);
        updateTotal();
    }

    /* --- Navbar active state --- */
    const currentPath = window.location.pathname;
    document.querySelectorAll('.nav-links a').forEach(function (link) {
        const href = link.getAttribute('href');
        if (href && currentPath.includes(href.split('?')[0])) {
            link.classList.add('active');
        }
    });

    /* --- Mobile navbar toggle (hamburger) --- */
    const hamburger = document.getElementById('hamburger');
    const navLinks  = document.querySelector('.nav-links');
    if (hamburger && navLinks) {
        hamburger.addEventListener('click', function () {
            navLinks.classList.toggle('nav-open');
            hamburger.setAttribute('aria-expanded', navLinks.classList.contains('nav-open'));
        });
        navLinks.querySelectorAll('a').forEach(function (link) {
            link.addEventListener('click', function () {
                navLinks.classList.remove('nav-open');
                hamburger.setAttribute('aria-expanded', 'false');
            });
        });
    }

    /* --- Smooth scroll for anchor links --- */
    document.querySelectorAll('a[href^="#"]').forEach(function (anchor) {
        anchor.addEventListener('click', function (e) {
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                e.preventDefault();
                target.scrollIntoView({ behavior: 'smooth', block: 'start' });
            }
        });
    });
});