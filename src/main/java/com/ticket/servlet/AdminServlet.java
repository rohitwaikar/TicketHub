package com.ticket.servlet;

import com.ticket.dao.TicketDAO;
import com.ticket.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    private final TicketDAO dao = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Fetch data
        req.setAttribute("users", dao.getAllUsers());
        req.setAttribute("tickets", dao.getAllTickets());

        req.getRequestDispatcher("admin.jsp").forward(req, resp);
    }
}