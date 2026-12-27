<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.ticket.model.User, com.ticket.model.Ticket" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
body {
    font-family: Georgia, serif;
    background: #0a0a0f;
    color: #f0ebe1;
    padding: 2rem;
}

h1 {
    color: #ffa500;
    margin-bottom: 1rem;
}

h2 {
    margin-top: 2rem;
    margin-bottom: 1rem;
    color: #ffa500;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(255,255,255,0.04);
    border-radius: 10px;
    overflow: hidden;
}

th, td {
    padding: 10px;
    text-align: left;
}

th {
    background: rgba(255,165,0,0.2);
    color: #ffa500;
}

tr:nth-child(even) {
    background: rgba(255,255,255,0.02);
}

tr:hover {
    background: rgba(255,165,0,0.1);
}
</style>

</head>
<body>

<h1>Admin Dashboard</h1>

<h2>All Users</h2>
<table>
<tr>
<th>ID</th><th>Username</th><th>Email</th><th>Role</th>
</tr>

<%
List<User> users = (List<User>) request.getAttribute("users");

if (users != null) {
    for (User u : users) {
%>
<tr>
<td><%= u.getId() %></td>
<td><%= u.getUsername() %></td>
<td><%= u.getEmail() %></td>
<td><%= u.getRole() %></td>
</tr>
<%
    }
}
%>
</table>

<h2>All Tickets</h2>
<table>
<tr>
<th>ID</th><th>User ID</th><th>Event</th><th>Date</th>
</tr>

<%
List<Ticket> tickets = (List<Ticket>) request.getAttribute("tickets");

if (tickets != null) {
    for (Ticket t : tickets) {
%>
<tr>
<td><%= t.getId() %></td>
<td><%= t.getUserId() %></td>
<td><%= t.getEventName() %></td>
<td><%= t.getEventDate() %></td>
</tr>
<%
    }
}
%>
</table>

</body>
</html>