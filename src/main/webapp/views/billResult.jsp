<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.icbt.model.Bill" %>
<%@ page import="java.time.LocalDate" %>
<%
    Bill bill = (Bill) request.getAttribute("bill");
    if (bill == null) {
        response.sendRedirect("bill.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/bill.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>

    <div class="invoice-container">
        <div class="invoice-wrapper">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-file-invoice-dollar"></i>
                </div>
                <h1>Invoice Details</h1>
                <p>Bill for reservation #<%= bill.getReservationNo() %></p>
            </div>

            <!-- Invoice Card -->
            <div class="invoice-card" id="invoice">
                
                <!-- Invoice Header -->
                <div class="invoice-header">
                    <div class="resort-info">
                        <i class="fas fa-umbrella-beach resort-icon"></i>
                        <h2>Ocean View Resort</h2>
                        <p>Beach Road, Galle, Sri Lanka</p>
                        <p><i class="fas fa-phone"></i> +94 71 123 4567</p>
                    </div>
                    <div class="invoice-info">
                        <div class="invoice-badge">INVOICE</div>
                        <p><strong>Date:</strong> <%= LocalDate.now() %></p>
                        <p><strong>Reservation No:</strong> #<%= bill.getReservationNo() %></p>
                    </div>
                </div>

                <!-- Guest Details -->
                <div class="guest-details">
                    <div class="detail-item">
                        <span class="detail-label">Guest Name</span>
                        <span class="detail-value"><%= bill.getGuestName() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Room Type</span>
                        <span class="detail-value room-badge">
                            <%= bill.getRoomType() %>
                        </span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Check In</span>
                        <span class="detail-value"><%= bill.getCheckIn() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Check Out</span>
                        <span class="detail-value"><%= bill.getCheckOut() %></span>
                    </div>
                </div>

                <!-- Invoice Table -->
                <table class="invoice-table">
                    <thead>
                        <tr>
                            <th>Description</th>
                            <th>Nights</th>
                            <th>Rate/Night (Rs.)</th>
                            <th>Total (Rs.)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>
                                <span class="room-type"><%= bill.getRoomType() %> Room</span>
                                <span class="stay-dates">(<%= bill.getCheckIn() %> to <%= bill.getCheckOut() %>)</span>
                            </td>
                            <td class="text-center"><%= bill.getNumberOfNights() %></td>
                            <td class="text-right">Rs. <%= String.format("%,.2f", bill.getPricePerNight()) %></td>
                            <td class="text-right">Rs. <%= String.format("%,.2f", bill.getTotalAmount()) %></td>
                        </tr>
                    </tbody>
                </table>

                <!-- Total Amount -->
                <div class="total-section">
                    <div class="total-row">
                        <span>Subtotal:</span>
                        <span>Rs. <%= String.format("%,.2f", bill.getTotalAmount()) %></span>
                    </div>
                    <div class="total-row">
                        <span>Tax (0%):</span>
                        <span>Rs. 0.00</span>
                    </div>
                    <div class="grand-total">
                        <span>Grand Total:</span>
                        <span>Rs. <%= String.format("%,.2f", bill.getTotalAmount()) %></span>
                    </div>
                </div>

                <!-- Footer Note -->
                <div class="invoice-footer">
                    <p>Thank you for choosing Ocean View Resort!</p>
                </div>

            </div>

            <!-- Action Buttons -->
            <div class="action-buttons no-print">
                <a href="<%=request.getContextPath()%>/views/bill.jsp" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    New Bill
                </a>
                <button onclick="window.print()" class="btn btn-primary">
                    <i class="fas fa-print"></i>
                    Print Invoice
                </button>
            </div>

        </div>
    </div>

</body>
</html>