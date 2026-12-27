package com.ticket.servlet;

import com.ticket.dao.TicketDAO;
import com.ticket.model.User;

import jakarta.servlet.*;

import jakarta.servlet.http.*;
import java.io.IOException;


public class LoginServlet extends HttpServlet {

    private final TicketDAO dao = new TicketDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action   = req.getParameter("action");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if ("register".equals(action)) {
            String email = req.getParameter("email");
            boolean ok   = dao.registerUser(username, password, email);
            if (ok) {
                resp.sendRedirect("login.jsp?msg=Registration+successful!+Please+login.");
            } else {
                resp.sendRedirect("login.jsp?error=Registration+failed.+Username+may+be+taken.");
            }
            return;
        }
        String role = req.getParameter("role");
        System.out.println("ROLE = " + role);

        // Default: login
        User user = dao.validateUser(username, password);

        if (user != null) {

            // 🔴 IMPORTANT: Role validation
            if (role != null && !user.getRole().equals(role)) {
                resp.sendRedirect("login.jsp?error=Invalid+role+selected");
                return;
            }

            HttpSession session = req.getSession();
            session.setAttribute("user", user);
        
            if ("ADMIN".equals(user.getRole())) {
                resp.sendRedirect("AdminServlet");
            } else {
                resp.sendRedirect("booking.jsp");
            }

        } else {
            resp.sendRedirect("login.jsp?error=Invalid+username+or+password");
        }}
    

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Logout
        req.getSession().invalidate();
        resp.sendRedirect("login.jsp?msg=Logged+out+successfully.");
    }
}
