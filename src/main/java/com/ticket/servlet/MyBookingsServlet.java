package com.ticket.servlet;

import com.ticket.dao.TicketDAO;
import com.ticket.model.User;

import jakarta.servlet.*;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;


public class MyBookingsServlet extends HttpServlet {

    private final TicketDAO dao = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        var tickets = dao.getTicketsByUser(user.getId());
        req.setAttribute("tickets", tickets);
        req.getRequestDispatcher("myBookings.jsp").forward(req, resp);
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
        int ticketId = Integer.parseInt(req.getParameter("ticketId"));

        dao.cancelTicket(ticketId, user.getId());
        resp.sendRedirect("MyBookingsServlet");
    }
}
