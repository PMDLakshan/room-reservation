<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<div class="navbar">
    <div class="nav-container">
        <!-- Left Side -->
        <div class="nav-left">
            <div class="logo-wrapper">
                <i class="fas fa-umbrella-beach"></i>
                <span class="logo-text">Ocean View Resort</span>
            </div>
        </div>

        <!-- Right Side - Desktop Menu -->
        <div class="nav-right">
            <a href="<%=request.getContextPath()%>/views/dashboard.jsp" class="nav-link active">
                <i class="fas fa-home"></i>
                <span>Dashboard</span>
            </a>
            <a href="<%=request.getContextPath()%>/views/addReservation.jsp" class="nav-link">
                <i class="fas fa-plus-circle"></i>
                <span>Add Reservation</span>
            </a>
            <a href="<%=request.getContextPath()%>/views/viewReservation.jsp" class="nav-link">
                <i class="fas fa-calendar-alt"></i>
                <span>View Reservations</span>
            </a>
            <a href="<%=request.getContextPath()%>/views/bill.jsp" class="nav-link">
                <i class="fas fa-receipt"></i>
                <span>Billing</span>
            </a>
            <a href="<%=request.getContextPath()%>/views/help.jsp" class="nav-link">
                <i class="fas fa-question-circle"></i>
                <span>Help</span>
            </a>
            <a href="<%=request.getContextPath()%>/LogoutServlet" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                <span>Logout</span>
            </a>
        </div>
    </div>
</div>