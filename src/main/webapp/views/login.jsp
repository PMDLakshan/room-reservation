<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View - Login</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/login.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="../js/validation.js"></script>
</head>
<body>

    <div class="container">
        <div class="header">
            <h1 class="main-title">
                <i class="fas fa-umbrella-beach"></i>
                Ocean View Reservation System
            </h1>
        </div>

        <div class="login-box">
            <div class="login-header">
                <div class="login-icon">
                    <i class="fas fa-lock"></i>
                </div>
                <h2>System Login</h2>
            </div>

            <% if(request.getParameter("error") != null) { %>
                <div class="error-msg">
                    <i class="fas fa-exclamation-circle"></i>
                    Invalid login
                </div>
            <% } %>

            <form action="<%=request.getContextPath()%>/LoginServlet" method="post" class="login-form">
                <div class="input-group">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" name="username" id="username" 
                           placeholder="Username" required>
                </div>

                <div class="input-group">
                    <i class="fas fa-key input-icon"></i>
                    <input type="password" name="password" id="password" 
                           placeholder="Password" required>
                </div>

                <button class="login-btn" type="submit">
                    <i class="fas fa-sign-in-alt"></i>
                    Login
                </button>
            </form>
        </div>
    </div>

</body>
</html>