<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>TicketHub — Book Your Experience</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Georgia', serif;
            background: #0a0a0f;
            color: #f0ebe1;
            min-height: 100vh;
            overflow-x: hidden;
        }
        .hero {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 2rem;
            background: radial-gradient(ellipse at 50% 40%, #1a0a2e 0%, #0a0a0f 70%);
            position: relative;
        }
        .hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.03'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
        }
        .badge {
            display: inline-block;
            background: rgba(255,165,0,0.15);
            border: 1px solid rgba(255,165,0,0.4);
            color: #ffa500;
            font-size: 0.75rem;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            padding: 0.4rem 1.2rem;
            border-radius: 2rem;
            margin-bottom: 1.5rem;
        }
        h1 {
            font-size: clamp(3rem, 8vw, 6rem);
            font-weight: 400;
            line-height: 1.05;
            letter-spacing: -0.02em;
            margin-bottom: 1.5rem;
        }
        h1 span { color: #ffa500; font-style: italic; }
        .subtitle {
            font-size: 1.1rem;
            color: rgba(240,235,225,0.6);
            max-width: 480px;
            line-height: 1.7;
            margin-bottom: 3rem;
        }
        .btn-group { display: flex; gap: 1rem; flex-wrap: wrap; justify-content: center; }
        .btn {
            padding: 0.9rem 2.5rem;
            border-radius: 0.25rem;
            font-size: 0.95rem;
            font-family: inherit;
            cursor: pointer;
            text-decoration: none;
            letter-spacing: 0.05em;
            transition: all 0.2s;
            border: none;
        }
        .btn-primary {
            background: #ffa500;
            color: #0a0a0f;
            font-weight: 700;
        }
        .btn-primary:hover { background: #ffb732; transform: translateY(-2px); }
        .btn-outline {
            background: transparent;
            color: #f0ebe1;
            border: 1px solid rgba(240,235,225,0.3);
        }
        .btn-outline:hover { border-color: #ffa500; color: #ffa500; }
        .features {
            display: flex;
            gap: 2rem;
            margin-top: 4rem;
            flex-wrap: wrap;
            justify-content: center;
        }
        .feature {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: rgba(240,235,225,0.5);
            font-size: 0.85rem;
        }
        .feature::before { content: '✦'; color: #ffa500; }
    </style>
</head>
<body>
    <div class="hero">
        <div class="badge">Event Ticketing Platform</div>
        <h1>Book Your Next<br><span>Experience</span></h1>
        <p class="subtitle">Concerts, Sports, Theatre & more. Secure your seat in seconds with instant confirmation.</p>
        <div class="btn-group">
            <a href="login.jsp" class="btn btn-primary" >Book Tickets </a>
            
            <a href="login.jsp" class="btn btn-outline">My Bookings </a>
            
        </div>
        <div class="features">
            <span class="feature">Instant Confirmation</span>
            <span class="feature">Secure Payments</span>
            <span class="feature">Easy Cancellation</span>
            <span class="feature">E-Tickets</span>
        </div>
    </div>
</body>
</html>
