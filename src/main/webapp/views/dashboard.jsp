<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="../css/navbar.css">
    <link rel="stylesheet" href="../css/dashboard.css">
</head>
<body>

    <!-- Include Navbar -->
    <%@ include file="../common/navbar.jsp" %>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <span class="role-badge">
                <i class="fas fa-user-tie"></i>
                STAFF
            </span>
            <h1>Welcome back, Staff Member!</h1>
            <p>
                <i class="fas fa-map-marker-alt"></i>
                Ocean View Resort • Staff Dashboard
            </p>
        </div>
    </section>

    <!-- Stats Cards Section -->
    <section class="stats-section">
        
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-door-open"></i>
            </div>
            <h2>80</h2>
            <p>Total Rooms</p>
            <span class="stat-trend positive">
                <i class="fas fa-arrow-up"></i> +5%
            </span>
        </div>

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <h2>50</h2>
            <p>Available Rooms</p>
            <span class="stat-trend positive">
                <i class="fas fa-arrow-up"></i> +12%
            </span>
        </div>

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-sign-in-alt"></i>
            </div>
            <h2>0</h2>
            <p>Today's Check-ins</p>
            <span class="stat-trend neutral">
                <i class="fas fa-minus"></i> No change
            </span>
        </div>

        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-sign-out-alt"></i>
            </div>
            <h2>0</h2>
            <p>Today's Check-outs</p>
            <span class="stat-trend neutral">
                <i class="fas fa-minus"></i> No change
            </span>
        </div>

    </section>

    <!-- Optional: Recent Activity Section -->
    <section class="recent-activity">
        <h3>Recent Activity</h3>
        <div class="activity-list">
            <div class="activity-item">
                <i class="fas fa-circle"></i>
                <span>No recent activities</span>
            </div>
        </div>
    </section>

</body>
</html>