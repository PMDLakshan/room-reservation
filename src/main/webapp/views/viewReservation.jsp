<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Reservations - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/viewReservation.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>
    <%@ page import="java.util.List" %>
    <%@ page import="com.icbt.model.Reservation" %>
    <%@ page import="com.icbt.dao.ReservationDAO" %>

    <%
    String message = (String) session.getAttribute("successMessage");
    if (message != null) {
    %>
    <script>
        alert("<%= message %>");
    </script>
    <%
        session.removeAttribute("successMessage");
    }
    %>

    <div class="reservation-container">
        <div class="reservation-wrapper">
            
            <!-- Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <h1>Reservation List</h1>
                <p>View and manage all reservations</p>
            </div>

            <!-- Table Card -->
            <div class="table-card">
                <table class="reservation-table">
                    <thead>
                        <tr>
                            <th>Reservation No</th>
                            <th>Guest Name</th>
                            <th>Contact</th>
                            <th>Room Type</th>
                            <th>Check In</th>
                            <th>Check Out</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        ReservationDAO dao = new ReservationDAO();
                        List<Reservation> reservations = dao.getAllReservations();

                        if (reservations.isEmpty()) {
                    %>
                        <tr>
                            <td colspan="7" class="empty-message">
                                <i class="fas fa-inbox"></i>
                                No reservations found
                            </td>
                        </tr>
                    <%
                        } else {
                            for (Reservation r : reservations) {
                    %>
                        <tr>
                            <td><span class="reservation-id"><%= r.getReservationNo() %></span></td>
                            <td><%= r.getGuestName() %></td>
                            <td><%= r.getContact() %></td>
                            <td>
                                <span class="room-type room-<%= r.getRoomType().toLowerCase() %>">
                                    <%= r.getRoomType() %>
                                </span>
                            </td>
                            <td><%= r.getCheckIn() %></td>
                            <td><%= r.getCheckOut() %></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="<%=request.getContextPath()%>/views/updateReservation.jsp?id=<%= r.getReservationNo() %>" 
                                       class="action-btn edit-btn" title="Edit Reservation">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="<%=request.getContextPath()%>/deleteReservation?id=<%= r.getReservationNo() %>" 
                                       class="action-btn delete-btn" 
                                       onclick="return confirm('Are you sure you want to delete this reservation?');"
                                       title="Delete Reservation">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    <%
                            }
                        }
                    %>
                    </tbody>
                </table>
            </div>

            <!-- Quick Stats -->
            <div class="stats-footer">
                <div class="stat-item">
                    <i class="fas fa-bed"></i>
                    <span>Total Reservations: <strong><%= reservations.size() %></strong></span>
                </div>
                <div class="stat-item">
                    <i class="fas fa-calendar-check"></i>
                    <span>Last Updated: Just now</span>
                </div>
            </div>

        </div>
    </div>

</body>
</html>