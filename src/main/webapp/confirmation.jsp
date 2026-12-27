<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ticket.model.Ticket, com.ticket.model.User" %>
<%
    User user   = (User)   session.getAttribute("user");
    Ticket t    = (Ticket) session.getAttribute("lastTicket");
    if (user == null || t == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmed — TicketHub</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Georgia', serif; background: #0a0a0f; color: #f0ebe1; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        .container { max-width: 500px; width: 100%; text-align: center; }
        .check {
            width: 72px; height: 72px; background: rgba(34,197,94,0.15);
            border: 2px solid rgba(34,197,94,0.4);
            border-radius: 50%; display: flex; align-items: center; justify-content: center;
            font-size: 2rem; margin: 0 auto 1.5rem;
            animation: pop 0.4s ease;
        }
        @keyframes pop { from { transform: scale(0.5); opacity: 0; } to { transform: scale(1); opacity: 1; } }
        h1 { font-size: 2rem; font-weight: 400; margin-bottom: 0.5rem; }
        .sub { color: rgba(240,235,225,0.5); margin-bottom: 2rem; font-size: 0.95rem; }

        .ticket-card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 1rem;
            padding: 2rem;
            text-align: left;
            position: relative;
            overflow: hidden;
        }
        .ticket-card::before {
            content: '';
            position: absolute; top: 0; left: 0; right: 0; height: 3px;
            background: linear-gradient(90deg, #ffa500, #ff6b35);
        }
        .ticket-id {
            font-size: 0.75rem; letter-spacing: 0.15em; color: #ffa500;
            text-transform: uppercase; margin-bottom: 1.5rem;
        }
        .row { display: flex; justify-content: space-between; align-items: baseline; padding: 0.6rem 0; border-bottom: 1px solid rgba(255,255,255,0.06); }
        .row:last-child { border-bottom: none; }
        .key { font-size: 0.78rem; letter-spacing: 0.08em; color: rgba(240,235,225,0.45); text-transform: uppercase; }
        .val { font-size: 0.95rem; }
        .price { font-size: 1.3rem; color: #ffa500; font-style: italic; }

        .btn-group { display: flex; gap: 0.75rem; margin-top: 2rem; }
        .btn {
            flex: 1; padding: 0.85rem;
            border-radius: 0.5rem;
            font-size: 0.9rem; font-weight: 600;
            font-family: inherit; cursor: pointer;
            text-decoration: none; text-align: center;
            transition: all 0.2s; border: none;
        }
        .btn-primary { background: #ffa500; color: #0a0a0f; }
        .btn-primary:hover { background: #ffb732; }
        .btn-outline { background: transparent; border: 1px solid rgba(255,255,255,0.2); color: #f0ebe1; }
        .btn-outline:hover { border-color: #ffa500; color: #ffa500; }
    </style>
</head>
<body>
<div class="container">
    <div class="check">✓</div>
    <h1>Booking Confirmed!</h1>
    <p class="sub">Your ticket has been successfully booked. See you there!</p>

    <div class="ticket-card">
        <div class="ticket-id">Ticket #<%= String.format("%06d", t.getId()) %></div>

        <div class="row">
            <span class="key">Event</span>
            <span class="val"><%= t.getEventName() %></span>
        </div>
        <div class="row">
            <span class="key">Date</span>
            <span class="val"><%= t.getEventDate() %></span>
        </div>
        <div class="row">
            <span class="key">Seat</span>
            <span class="val"><%= t.getSeatNumber() %></span>
        </div>
        <div class="row">
            <span class="key">Type</span>
            <span class="val"><%= t.getTicketType() %></span>
        </div>
        <div class="row">
            <span class="key">Booked By</span>
            <span class="val"><%= user.getUsername() %></span>
        </div>
        <div class="row">
            <span class="key">Amount Paid</span>
            <span class="val price">₹<%= t.getPrice() %></span>
        </div>
    </div>

    <div class="btn-group">
        <a href="booking.jsp" class="btn btn-primary">Book Another</a>
        <a href="MyBookingsServlet" class="btn btn-outline">My Bookings</a>
    </div>
</div>
</body>
</html>
