package com.ticket.servlet;

import com.ticket.dao.TicketDAO;
import com.ticket.model.Ticket;
import com.ticket.model.User;

import jakarta.servlet.*;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;


public class BookingServlet extends HttpServlet {

    private final TicketDAO dao = new TicketDAO();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Redirect user if they try to access servlet directly
        resp.sendRedirect("booking.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        Ticket ticket = new Ticket();
        ticket.setUserId(user.getId());
        ticket.setEventName(req.getParameter("eventName"));
        ticket.setEventDate(req.getParameter("eventDate"));
        ticket.setSeatNumber(req.getParameter("seatNumber"));
        ticket.setTicketType(req.getParameter("ticketType"));

        // Price based on ticket type
        String type = req.getParameter("ticketType");
        BigDecimal price;
        switch (type) {
            case "VIP":      price = new BigDecimal("2500.00"); break;
            case "Premium":  price = new BigDecimal("1500.00"); break;
            default:         price = new BigDecimal("500.00");  break;
        }
        ticket.setPrice(price);

        boolean booked = dao.bookTicket(ticket);
        if (booked) {
            session.setAttribute("lastTicket", ticket);
            resp.sendRedirect("confirmation.jsp");
        } else {
            req.setAttribute("error", "Booking failed. Please try again.");
            req.getRequestDispatcher("booking.jsp").forward(req, resp);
        }
    }
}
