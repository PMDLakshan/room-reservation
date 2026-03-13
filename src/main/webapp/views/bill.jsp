<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Billing - Ocean View Resort</title>
    
    <!-- Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <!-- CSS Files -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/dashboard.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/bill.css">
</head>
<body>

    <%@ include file="../common/navbar.jsp" %>

    <div class="billing-container">
        <div class="billing-wrapper">
            
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-icon">
                    <i class="fas fa-file-invoice"></i>
                </div>
                <h1>Calculate Bill</h1>
                <p>Enter reservation number to generate invoice</p>
            </div>

            <!-- Bill Calculator Card -->
            <div class="bill-card">
                <form action="<%= request.getContextPath() %>/bill" method="post" class="bill-form">
                    
                    <div class="form-group">
                        <label for="reservationNo">
                            <i class="fas fa-hashtag"></i>
                            Reservation Number
                        </label>
                        <input type="text" 
                               id="reservationNo"
                               name="reservationNo" 
                               placeholder="Enter reservation number (e.g., RES001)"
                               required>
                        <span class="input-hint">Enter the reservation number to calculate the bill</span>
                    </div>

                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-calculator"></i>
                        Calculate Bill
                    </button>

                </form>
            </div>

            <!-- Quick Info -->
            <div class="info-tip">
                <i class="fas fa-info-circle"></i>
                <span>The bill will include room charges based on number of nights</span>
            </div>

        </div>
    </div>

</body>
</html>