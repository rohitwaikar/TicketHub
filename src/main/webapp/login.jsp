<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") != null) {
        response.sendRedirect("booking.jsp");
        return;
    }
    String error = request.getParameter("error");
    String msg   = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login — TicketHub</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Georgia', serif;
            background: #0a0a0f;
            color: #f0ebe1;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }
        .card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 1rem;
            padding: 2.5rem;
            width: 100%;
            max-width: 420px;
        }
        .logo { color: #ffa500; font-size: 1.5rem; font-style: italic; margin-bottom: 2rem; text-align: center; }
        .tabs { display: flex; gap: 0; margin-bottom: 2rem; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .tab {
            flex: 1; padding: 0.75rem; text-align: center; cursor: pointer;
            color: rgba(240,235,225,0.5); font-size: 0.9rem; transition: all 0.2s;
            border-bottom: 2px solid transparent; margin-bottom: -1px;
        }
        .tab.active { color: #ffa500; border-bottom-color: #ffa500; }
        .form-group { margin-bottom: 1.2rem; }
        label { display: block; font-size: 0.8rem; letter-spacing: 0.1em; color: rgba(240,235,225,0.6); margin-bottom: 0.5rem; text-transform: uppercase; }
        input[type=text], input[type=password], input[type=email] {
            width: 100%; padding: 0.75rem 1rem;
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 0.5rem;
            color: #f0ebe1;
            font-size: 1rem;
            font-family: inherit;
            transition: border-color 0.2s;
        }
        input:focus { outline: none; border-color: #ffa500; }
        .btn {
            width: 100%; padding: 0.9rem;
            background: #ffa500; color: #0a0a0f;
            border: none; border-radius: 0.5rem;
            font-size: 1rem; font-weight: 700;
            font-family: inherit; cursor: pointer;
            transition: background 0.2s;
            margin-top: 0.5rem;
        }
        .btn:hover { background: #ffb732; }
        .alert {
            padding: 0.75rem 1rem; border-radius: 0.5rem;
            margin-bottom: 1.5rem; font-size: 0.9rem;
        }
        .alert-error { background: rgba(220,38,38,0.15); border: 1px solid rgba(220,38,38,0.3); color: #fca5a5; }
        .alert-success { background: rgba(34,197,94,0.12); border: 1px solid rgba(34,197,94,0.3); color: #86efac; }
        .panel { display: none; }
        .panel.active { display: block; }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">✦ TicketHub</div>

    <% if (error != null) { %>
        <div class="alert alert-error"><%= error %></div>
    <% } %>
    <% if (msg != null) { %>
        <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <div class="tabs">
        <div class="tab active" onclick="switchTab('login', this)">Sign In</div>
        <div class="tab" onclick="switchTab('register', this)">Register</div>
    </div>

    <div class="panel active" id="login">

    <div style="display:flex; gap:2rem;">

        <!-- USER LOGIN -->
        <div style="flex:1;">
            <h2>User Login</h2>
            <form action="LoginServlet" method="post">
                <input type="hidden" name="role" value="USER">

                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <button type="submit" class="btn">Login as User</button>
            </form>
        </div>

        <!-- ADMIN LOGIN -->
        <div style="flex:1;">
            <h2>Admin Login</h2>
            <form action="LoginServlet" method="post">
                <input type="hidden" name="role" value="ADMIN">

                <div class="form-group">
                    <label>Admin Username</label>
                    <input type="text" name="username" required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <button type="submit" class="btn">Login as Admin</button>
            </form>
        </div>

    </div>

</div>

    <!-- REGISTER FORM -->
    <div class="panel" id="register">
        <form action="LoginServlet" method="post">
            <input type="hidden" name="action" value="register">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" required placeholder="choose a username">
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required placeholder="you@example.com">
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="min 6 characters">
            </div>
            <button type="submit" class="btn">Create Account</button>
        </form>
    </div>
</div>

<script>
    function switchTab(id, el) {
        document.querySelectorAll('.panel').forEach(p => p.classList.remove('active'));
        document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
        document.getElementById(id).classList.add('active');
        el.classList.add('active');
    }
</script>
</body>
</html>
