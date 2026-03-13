<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help Guide - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/help.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>

    <div class="help-container">
        <div class="help-wrapper">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-question-circle"></i>
                </div>
                <h1>Help Guide</h1>
                <p>Learn how to use the Ocean View Reservation System</p>
            </div>

            <!-- Help Cards Grid -->
            <div class="help-grid">
                
                <!-- Login Card -->
                <div class="help-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-sign-in-alt"></i>
                        </div>
                        <h2>1. Login</h2>
                    </div>
                    <div class="card-body">
                        <p>Enter your registered username and password to access the system dashboard. If login fails, verify your credentials or contact the administrator.</p>
                        <div class="tip">
                            <i class="fas fa-lightbulb"></i>
                            <span>Default credentials are provided by your administrator</span>
                        </div>
                    </div>
                </div>

                <!-- Add Reservation Card -->
                <div class="help-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        <h2>2. Add Reservation</h2>
                    </div>
                    <div class="card-body">
                        <ul class="help-list">
                            <li><i class="fas fa-chevron-right"></i> Navigate to <strong>Add Reservation</strong></li>
                            <li><i class="fas fa-chevron-right"></i> Enter guest details (name, address, contact)</li>
                            <li><i class="fas fa-chevron-right"></i> Select room type: Standard, Deluxe, or Suite</li>
                            <li><i class="fas fa-chevron-right"></i> Choose Check-In and Check-Out dates</li>
                            <li><i class="fas fa-chevron-right"></i> Click <strong>Save Reservation</strong> to confirm</li>
                        </ul>
                        <div class="warning">
                            <i class="fas fa-exclamation-triangle"></i>
                            <span>Check-out must be after check-in date</span>
                        </div>
                    </div>
                </div>

                <!-- View Reservations Card -->
                <div class="help-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-calendar-alt"></i>
                        </div>
                        <h2>3. View Reservations</h2>
                    </div>
                    <div class="card-body">
                        <ul class="help-list">
                            <li><i class="fas fa-chevron-right"></i> Go to <strong>View Reservation</strong> to see all bookings</li>
                            <li><i class="fas fa-chevron-right"></i> Use <i class="fas fa-edit" style="color: #3b82f6;"></i> to edit reservation</li>
                            <li><i class="fas fa-chevron-right"></i> Use <i class="fas fa-trash" style="color: #ef4444;"></i> to delete permanently</li>
                        </ul>
                        <div class="warning">
                            <i class="fas fa-exclamation-triangle"></i>
                            <span>Deleted reservations cannot be recovered</span>
                        </div>
                    </div>
                </div>

                <!-- Update Reservation Card -->
                <div class="help-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-edit"></i>
                        </div>
                        <h2>4. Update Reservation</h2>
                    </div>
                    <div class="card-body">
                        <ul class="help-list">
                            <li><i class="fas fa-chevron-right"></i> Edit guest information or dates as needed</li>
                            <li><i class="fas fa-chevron-right"></i> Date validation rules still apply</li>
                            <li><i class="fas fa-chevron-right"></i> Click <strong>Update Reservation</strong> to save changes</li>
                        </ul>
                    </div>
                </div>

                <!-- Billing Card -->
                <div class="help-card">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-file-invoice"></i>
                        </div>
                        <h2>5. Billing</h2>
                    </div>
                    <div class="card-body">
                        <ul class="help-list">
                            <li><i class="fas fa-chevron-right"></i> Go to <strong>Billing</strong> section</li>
                            <li><i class="fas fa-chevron-right"></i> Enter the Reservation Number</li>
                            <li><i class="fas fa-chevron-right"></i> System calculates: nights × rate</li>
                            <li><i class="fas fa-chevron-right"></i> Invoice generated automatically</li>
                            <li><i class="fas fa-chevron-right"></i> Print option available for guests</li>
                        </ul>
                        <div class="tip">
                            <i class="fas fa-database"></i>
                            <span>Bills are automatically stored in database</span>
                        </div>
                    </div>
                </div>

                <!-- Important Notes Card -->
                <div class="help-card important">
                    <div class="card-header">
                        <div class="card-icon">
                            <i class="fas fa-exclamation-circle"></i>
                        </div>
                        <h2>Important Notes</h2>
                    </div>
                    <div class="card-body">
                        <ul class="help-list">
                            <li><i class="fas fa-check-circle" style="color: #22c55e;"></i> All data stored securely in database</li>
                            <li><i class="fas fa-times-circle" style="color: #ef4444;"></i> Deleted reservations cannot be recovered</li>
                            <li><i class="fas fa-info-circle" style="color: #3b82f6;"></i> Ensure accurate guest information</li>
                        </ul>
                    </div>
                </div>

            </div>

            <!-- Quick Contact -->
            <div class="contact-section">
                <h3>Need more help?</h3>
                <div class="contact-info">
                    <div class="contact-item">
                        <i class="fas fa-envelope"></i>
                        <span>support@oceanview.com</span>
                    </div>
                    <div class="contact-item">
                        <i class="fas fa-phone"></i>
                        <span>+94 71 123 4567</span>
                    </div>
                </div>
            </div>

        </div>
    </div>

</body>
</html>