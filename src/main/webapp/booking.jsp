<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ticket.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Tickets — TicketHub</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Georgia', serif; background: #0a0a0f; color: #f0ebe1; min-height: 100vh; }
        nav {
            display: flex; justify-content: space-between; align-items: center;
            padding: 1.25rem 2rem;
            border-bottom: 1px solid rgba(255,255,255,0.08);
            background: rgba(255,255,255,0.02);
        }
        .nav-logo { color: #ffa500; font-style: italic; font-size: 1.2rem; }
        .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        .nav-links a { color: rgba(240,235,225,0.6); text-decoration: none; font-size: 0.9rem; transition: color 0.2s; }
        .nav-links a:hover { color: #ffa500; }
        .nav-user { color: rgba(240,235,225,0.8); font-size: 0.85rem; }

        .container { max-width: 700px; margin: 3rem auto; padding: 0 1.5rem; }
        h1 { font-size: 2rem; font-weight: 400; margin-bottom: 0.5rem; }
        .subtitle { color: rgba(240,235,225,0.5); margin-bottom: 2rem; font-size: 0.95rem; }

        .card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 1rem;
            padding: 2rem;
        }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem; }
        .form-group { margin-bottom: 1.4rem; }
        .form-group.full { grid-column: 1 / -1; }
        label { display: block; font-size: 0.78rem; letter-spacing: 0.12em; color: rgba(240,235,225,0.55); margin-bottom: 0.5rem; text-transform: uppercase; }
        select, input[type=text], input[type=date] {
            width: 100%; padding: 0.75rem 1rem;
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 0.5rem;
            color: #f0ebe1;
            font-size: 0.95rem;
            font-family: inherit;
            transition: border-color 0.2s;
        }
        select:focus, input:focus { outline: none; border-color: #ffa500; }
        select option { background: #1a1a2e; }

        .ticket-types { display: grid; grid-template-columns: repeat(3, 1fr); gap: 0.75rem; }
        .ticket-type {
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 0.75rem;
            padding: 1rem;
            cursor: pointer;
            transition: all 0.2s;
            text-align: center;
        }
        .ticket-type:hover { border-color: rgba(255,165,0,0.4); background: rgba(255,165,0,0.05); }
        .ticket-type.selected { border-color: #ffa500; background: rgba(255,165,0,0.1); }
        .ticket-type input { display: none; }
        .ticket-label { font-size: 0.85rem; font-weight: 600; display: block; margin-bottom: 0.3rem; }
        .ticket-price { font-size: 1.1rem; color: #ffa500; font-style: italic; }
        .ticket-perks { font-size: 0.7rem; color: rgba(240,235,225,0.45); margin-top: 0.25rem; }

        .btn {
            width: 100%; padding: 1rem;
            background: #ffa500; color: #0a0a0f;
            border: none; border-radius: 0.5rem;
            font-size: 1rem; font-weight: 700;
            font-family: inherit; cursor: pointer;
            transition: background 0.2s;
            margin-top: 1rem;
        }
        .btn:hover { background: #ffb732; }
        .alert-error {
            background: rgba(220,38,38,0.15); border: 1px solid rgba(220,38,38,0.3);
            color: #fca5a5; padding: 0.75rem 1rem; border-radius: 0.5rem; margin-bottom: 1.5rem;
        }
        .section-title { font-size: 0.78rem; letter-spacing: 0.12em; color: rgba(240,235,225,0.55); text-transform: uppercase; margin-bottom: 0.75rem; }
    </style>
</head>
<body>
<nav>
    <div class="nav-logo">✦ TicketHub</div>
    <div class="nav-links">
        <a href="MyBookingsServlet">My Bookings</a>
        <a href="LoginServlet">Logout</a>
    </div>
    <div class="nav-user">Hello, <%= user.getUsername() %></div>
</nav>

<div class="container">
    <h1>Book a Ticket</h1>
    <p class="subtitle">Fill in the details below to reserve your seat.</p>

    <% if (error != null) { %>
        <div class="alert-error"><%= error %></div>
    <% } %>

    <div class="card">
        <form action="BookingServlet" method="post">

            <div class="form-row">
                <div class="form-group">
                    <label>Event Name</label>
                    <select name="eventName" required>
                        <option value="">— Select Event —</option>
                        <option>Coldplay World Tour 2026</option>
                        <option>IPL Final — Mumbai vs Delhi</option>
                        <option>Hamilton — The Musical</option>
                        <option>Sunburn Festival Goa</option>
                        <option>Comedy Night with Kapil</option>
                        <option>F1 Indian Grand Prix</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Event Date</label>
                    <input type="date" name="eventDate" required
                           min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                </div>
            </div>

            <div class="form-group">
                <label>Seat / Section Number</label>
                <input type="text" name="seatNumber" placeholder="e.g. A-12, Block C Row 5" required>
            </div>

            <div class="form-group">
                <div class="section-title">Ticket Type</div>
                <div class="ticket-types">
                    <label class="ticket-type" onclick="selectType(this)">
                        <input type="radio" name="ticketType" value="General" checked>
                        <span class="ticket-label">General</span>
                        <span class="ticket-price">₹500</span>
                        <span class="ticket-perks">Standard entry</span>
                    </label>
                    <label class="ticket-type" onclick="selectType(this)">
                        <input type="radio" name="ticketType" value="Premium">
                        <span class="ticket-label">Premium</span>
                        <span class="ticket-price">₹1,500</span>
                        <span class="ticket-perks">Better view + lounge</span>
                    </label>
                    <label class="ticket-type" onclick="selectType(this)">
                        <input type="radio" name="ticketType" value="VIP">
                        <span class="ticket-label">VIP</span>
                        <span class="ticket-price">₹2,500</span>
                        <span class="ticket-perks">Front row + backstage</span>
                    </label>
                </div>
            </div>

            <button type="submit" class="btn">Confirm Booking →</button>
        </form>
    </div>
</div>

<script>
    // Pre-select General on load
    document.querySelector('.ticket-type').classList.add('selected');

    function selectType(el) {
        document.querySelectorAll('.ticket-type').forEach(t => t.classList.remove('selected'));
        el.classList.add('selected');
    }
</script>
</body>
</html>
