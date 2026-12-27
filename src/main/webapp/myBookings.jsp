<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ticket.model.Ticket, com.ticket.model.User, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    List<Ticket> tickets = (List<Ticket>) request.getAttribute("tickets");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bookings — TicketHub</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Georgia', serif; background: #0a0a0f; color: #f0ebe1; min-height: 100vh; }
        nav {
            display: flex; justify-content: space-between; align-items: center;
            padding: 1.25rem 2rem;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .nav-logo { color: #ffa500; font-style: italic; font-size: 1.2rem; }
        .nav-links a { color: rgba(240,235,225,0.6); text-decoration: none; font-size: 0.9rem; margin-left: 1.5rem; transition: color 0.2s; }
        .nav-links a:hover { color: #ffa500; }

        .container { max-width: 900px; margin: 2.5rem auto; padding: 0 1.5rem; }
        h1 { font-size: 2rem; font-weight: 400; margin-bottom: 0.5rem; }
        .subtitle { color: rgba(240,235,225,0.5); margin-bottom: 2rem; font-size: 0.95rem; }

        .empty {
            text-align: center; padding: 4rem 2rem;
            background: rgba(255,255,255,0.03);
            border: 1px dashed rgba(255,255,255,0.1);
            border-radius: 1rem;
        }
        .empty-icon { font-size: 3rem; margin-bottom: 1rem; }
        .empty p { color: rgba(240,235,225,0.5); margin-bottom: 1.5rem; }

        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 1.25rem; }
        .ticket-card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 1rem;
            overflow: hidden;
            transition: border-color 0.2s, transform 0.2s;
        }
        .ticket-card:hover { border-color: rgba(255,165,0,0.3); transform: translateY(-2px); }
        .card-header {
            padding: 1.25rem;
            border-bottom: 1px solid rgba(255,255,255,0.07);
            position: relative;
        }
        .card-header::before {
            content: '';
            position: absolute; top: 0; left: 0; right: 0; height: 2px;
            background: linear-gradient(90deg, #ffa500, transparent);
        }
        .event-name { font-size: 1rem; font-weight: 600; margin-bottom: 0.25rem; }
        .ticket-id-badge {
            font-size: 0.7rem; color: rgba(255,165,0,0.8);
            letter-spacing: 0.1em; text-transform: uppercase;
        }
        .card-body { padding: 1.25rem; }
        .detail { display: flex; justify-content: space-between; margin-bottom: 0.6rem; font-size: 0.85rem; }
        .detail-key { color: rgba(240,235,225,0.45); }
        .price { color: #ffa500; font-style: italic; font-size: 1rem; }
        .type-badge {
            display: inline-block;
            padding: 0.2rem 0.6rem;
            border-radius: 0.25rem;
            font-size: 0.72rem;
            font-weight: 700;
            letter-spacing: 0.05em;
        }
        .type-General { background: rgba(100,100,100,0.25); color: #aaa; }
        .type-Premium { background: rgba(99,102,241,0.2); color: #a5b4fc; }
        .type-VIP { background: rgba(255,165,0,0.15); color: #ffa500; }

        .cancel-form { padding: 0 1.25rem 1.25rem; }
        .btn-cancel {
            width: 100%; padding: 0.6rem;
            background: transparent;
            border: 1px solid rgba(220,38,38,0.3);
            color: rgba(252,165,165,0.8);
            border-radius: 0.4rem;
            font-family: inherit; font-size: 0.82rem;
            cursor: pointer; transition: all 0.2s;
        }
        .btn-cancel:hover { background: rgba(220,38,38,0.1); border-color: rgba(220,38,38,0.6); color: #fca5a5; }

        .btn-book {
            display: inline-block; padding: 0.8rem 2rem;
            background: #ffa500; color: #0a0a0f;
            border-radius: 0.5rem; text-decoration: none;
            font-weight: 700; font-size: 0.9rem;
            transition: background 0.2s;
        }
        .btn-book:hover { background: #ffb732; }
    </style>
</head>
<body>
<nav>
    <div class="nav-logo">✦ TicketHub</div>
    <div class="nav-links">
        <a href="booking.jsp">Book New</a>
        <a href="LoginServlet">Logout</a>
    </div>
</nav>

<div class="container">
    <h1>My Bookings</h1>
    <p class="subtitle">Welcome back, <strong><%= user.getUsername() %></strong> — here are all your tickets.</p>

    <% if (tickets == null || tickets.isEmpty()) { %>
        <div class="empty">
            <div class="empty-icon">🎫</div>
            <p>You haven't booked any tickets yet.</p>
            <a href="booking.jsp" class="btn-book">Book Your First Ticket</a>
        </div>
    <% } else { %>
        <div class="grid">
            <% for (Ticket t : tickets) { %>
            <div class="ticket-card">
                <div class="card-header">
                    <div class="event-name"><%= t.getEventName() %></div>
                    <div class="ticket-id-badge">Ticket #<%= String.format("%06d", t.getId()) %></div>
                </div>
                <div class="card-body">
                    <div class="detail">
                        <span class="detail-key">Date</span>
                        <span><%= t.getEventDate() %></span>
                    </div>
                    <div class="detail">
                        <span class="detail-key">Seat</span>
                        <span><%= t.getSeatNumber() %></span>
                    </div>
                    <div class="detail">
                        <span class="detail-key">Type</span>
                        <span class="type-badge type-<%= t.getTicketType() %>"><%= t.getTicketType() %></span>
                    </div>
                    <div class="detail">
                        <span class="detail-key">Paid</span>
                        <span class="price">₹<%= t.getPrice() %></span>
                    </div>
                </div>
                <div class="cancel-form">
                    <form action="MyBookingsServlet" method="post"
                          onsubmit="return confirm('Cancel this ticket? This cannot be undone.')">
                        <input type="hidden" name="ticketId" value="<%= t.getId() %>">
                        <button type="submit" class="btn-cancel">Cancel Ticket</button>
                    </form>
                </div>
            </div>
            <% } %>
        </div>
    <% } %>
</div>
</body>
</html>
