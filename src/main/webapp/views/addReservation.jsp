<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Reservation - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/addReservation.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>

    <div class="reservation-container">
        <div class="reservation-wrapper">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-calendar-plus"></i>
                </div>
                <h1>Add New Reservation</h1>
                <p>Fill in the details to create a new booking</p>
            </div>

            <!-- Messages -->
            <% if (request.getAttribute("successMessage") != null) { %>
                <div class="alert success">
                    <i class="fas fa-check-circle"></i>
                    <span><%= request.getAttribute("successMessage") %></span>
                </div>
            <% } %>
            
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert error">
                    <i class="fas fa-exclamation-circle"></i>
                    <span><%= request.getAttribute("errorMessage") %></span>
                </div>
            <% } %>

            <!-- Reservation Form -->
            <div class="form-card">
                <form action="<%= request.getContextPath() %>/addReservation" method="post" class="reservation-form" id="reservationForm">
                    
                    <!-- Row 1: Reservation No -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="reservationNo">
                                <i class="fas fa-hashtag"></i>
                                Reservation Number
                            </label>
                            <input type="text" 
                                   id="reservationNo"
                                   name="reservationNo"
                                   value="<%= request.getAttribute("reservationNo") != null ? request.getAttribute("reservationNo") : "" %>"
                                   placeholder="e.g., RES001"
                                   required>
                        </div>
                    </div>

                    <!-- Row 2: Guest Name -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="guestName">
                                <i class="fas fa-user"></i>
                                Guest Name
                            </label>
                            <input type="text" 
                                   id="guestName"
                                   name="guestName"
                                   value="<%= request.getAttribute("guestName") != null ? request.getAttribute("guestName") : "" %>"
                                   placeholder="Enter guest full name"
                                   required>
                        </div>
                    </div>

                    <!-- Row 3: Address -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="address">
                                <i class="fas fa-map-marker-alt"></i>
                                Address
                            </label>
                            <input type="text" 
                                   id="address"
                                   name="address"
                                   value="<%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %>"
                                   placeholder="Enter guest address"
                                   required>
                        </div>
                    </div>

                    <!-- Row 4: Contact -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="contact">
                                <i class="fas fa-phone"></i>
                                Contact Number
                            </label>
                            <input type="tel" 
                                   id="contact"
                                   name="contact"
                                   value="<%= request.getAttribute("contact") != null ? request.getAttribute("contact") : "" %>"
                                   placeholder="Enter contact number"
                                   required>
                        </div>
                    </div>

                    <!-- Row 5: Room Type -->
                    <div class="form-row">
                        <div class="form-group">
                            <label for="roomType">
                                <i class="fas fa-bed"></i>
                                Room Type
                            </label>
                            <select name="roomType" id="roomType" required class="room-select">
                                <option value="" disabled selected>-- Select Room Type --</option>
                                <option value="Standard" 
                                    <%= "Standard".equals(request.getAttribute("roomType")) ? "selected" : "" %>>
                                    <i class="fas fa-bed"></i> Standard 
                                </option>
                                <option value="Deluxe"
                                    <%= "Deluxe".equals(request.getAttribute("roomType")) ? "selected" : "" %>>
                                    <i class="fas fa-star"></i> Deluxe
                                </option>
                                <option value="Suite"
                                    <%= "Suite".equals(request.getAttribute("roomType")) ? "selected" : "" %>>
                                    <i class="fas fa-crown"></i> Suite
                                </option>
                            </select>
                        </div>
                    </div>

                    <!-- Row 6: Check In & Check Out (Two columns) -->
                    <div class="form-row double">
                        <div class="form-group">
                            <label for="checkIn">
                                <i class="fas fa-sign-in-alt"></i>
                                Check In Date
                            </label>
                            <input type="date" 
                                   id="checkIn"
                                   name="checkIn"
                                   value="<%= request.getAttribute("checkIn") != null ? request.getAttribute("checkIn") : "" %>"
                                   required
                                   min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                        </div>

                        <div class="form-group">
                            <label for="checkOut">
                                <i class="fas fa-sign-out-alt"></i>
                                Check Out Date
                            </label>
                            <input type="date" 
                                   id="checkOut"
                                   name="checkOut"
                                   value="<%= request.getAttribute("checkOut") != null ? request.getAttribute("checkOut") : "" %>"
                                   required
                                   min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                        </div>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <button type="reset" class="btn btn-secondary" onclick="clearForm()">
                            <i class="fas fa-undo"></i>
                            Reset
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i>
                            Save Reservation
                        </button>
                    </div>

                </form>
            </div>

            <!-- Quick Tips -->
            <div class="info-tips">
                <div class="tip">
                    <i class="fas fa-info-circle"></i>
                    <span>All fields are required</span>
                </div>
                <div class="tip">
                    <i class="fas fa-calendar-check"></i>
                    <span>Check-out must be after check-in</span>
                </div>
            </div>

        </div>
    </div>

    <script>
        // Form validation for dates
        document.getElementById('reservationForm').addEventListener('submit', function(e) {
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

        function clearForm() {
            if(confirm('Are you sure you want to reset all fields?')) {
                document.getElementById('reservationForm').reset();
            }
        }
    </script>

</body>
</html>