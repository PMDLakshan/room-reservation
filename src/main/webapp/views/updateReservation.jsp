<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.icbt.dao.ReservationDAO" %>
<%@ page import="com.icbt.model.Reservation" %>

<%
    String id = request.getParameter("id");
    ReservationDAO dao = new ReservationDAO();
    Reservation r = dao.getReservationById(id);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Reservation - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/form.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>

    <div class="update-container">
        <div class="update-wrapper">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-edit"></i>
                </div>
                <h1>Update Reservation</h1>
                <p>Reservation #<%= r.getReservationNo() %></p>
            </div>

            <!-- Update Form Card -->
            <div class="form-card">
                <form action="<%=request.getContextPath()%>/updateReservation" method="post" class="update-form" id="updateForm">
                    
                    <input type="hidden" name="reservationNo" value="<%= r.getReservationNo() %>">

                    <!-- Guest Name -->
                    <div class="form-group">
                        <label for="guestName">
                            <i class="fas fa-user"></i>
                            Guest Name
                        </label>
                        <input type="text" 
                               id="guestName"
                               name="guestName" 
                               value="<%= r.getGuestName() %>" 
                               placeholder="Enter guest full name"
                               required>
                    </div>

                    <!-- Address -->
                    <div class="form-group">
                        <label for="address">
                            <i class="fas fa-map-marker-alt"></i>
                            Address
                        </label>
                        <input type="text" 
                               id="address"
                               name="address" 
                               value="<%= r.getAddress() %>" 
                               placeholder="Enter guest address"
                               required>
                    </div>

                    <!-- Contact -->
                    <div class="form-group">
                        <label for="contact">
                            <i class="fas fa-phone"></i>
                            Contact Number
                        </label>
                        <input type="tel" 
                               id="contact"
                               name="contact" 
                               value="<%= r.getContact() %>" 
                               placeholder="Enter contact number"
                               required>
                    </div>

                    <!-- Room Type -->
                    <div class="form-group">
                        <label for="roomType">
                            <i class="fas fa-bed"></i>
                            Room Type
                        </label>
                        <select name="roomType" id="roomType" required class="room-select">
                            <option value="Standard" <%= "Standard".equals(r.getRoomType()) ? "selected" : "" %>>
                                Standard Room
                            </option>
                            <option value="Deluxe" <%= "Deluxe".equals(r.getRoomType()) ? "selected" : "" %>>
                                Deluxe Room
                            </option>
                            <option value="Suite" <%= "Suite".equals(r.getRoomType()) ? "selected" : "" %>>
                                Executive Suite
                            </option>
                        </select>
                    </div>

                    <!-- Check In & Check Out (Two columns) -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="checkIn">
                                <i class="fas fa-sign-in-alt"></i>
                                Check In
                            </label>
                            <input type="date" 
                                   id="checkIn"
                                   name="checkIn" 
                                   value="<%= r.getCheckIn() %>" 
                                   required>
                        </div>

                        <div class="form-group">
                            <label for="checkOut">
                                <i class="fas fa-sign-out-alt"></i>
                                Check Out
                            </label>
                            <input type="date" 
                                   id="checkOut"
                                   name="checkOut" 
                                   value="<%= r.getCheckOut() %>" 
                                   required>
                        </div>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <a href="<%=request.getContextPath()%>/views/viewReservation.jsp" class="btn btn-secondary">
                            <i class="fas fa-times"></i>
                            Cancel
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i>
                            Update Reservation
                        </button>
                    </div>

                </form>
            </div>

            <!-- Date Validation Tip -->
            <div class="info-tip">
                <i class="fas fa-info-circle"></i>
                <span>Check-out date must be after check-in date</span>
            </div>

        </div>
    </div>

    <script>
        // Form validation for dates
        document.getElementById('updateForm').addEventListener('submit', function(e) {
            const checkIn = new Date(document.getElementById('checkIn').value);
            const checkOut = new Date(document.getElementById('checkOut').value);
            
            if (checkOut <= checkIn) {
                e.preventDefault();
                alert('Check-out date must be after check-in date');
            }
        });

        // Set minimum date for check-out based on check-in
        document.getElementById('checkIn').addEventListener('change', function() {
            const checkIn = this.value;
            document.getElementById('checkOut').min = checkIn;
        });
    </script>

</body>
</html>