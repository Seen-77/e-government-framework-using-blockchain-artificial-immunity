<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Statement" %>
<%@ include file="connect.jsp" %>
<%!
    // Helper method to render a simple, clean error page
    private void showError(JspWriter out, String message, String backUrl) throws java.io.IOException {
        out.println("<html><head><title>Error</title>");
        out.println("<style>body{font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; background-color: #f4f4f4;} .card{padding: 40px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); background-color: white; text-align: center;} h2{color: #dc3545;} a{color: #0d6efd; text-decoration: none; font-weight: bold;}</style>");
        out.println("</head><body><div class='card'><h2>Error</h2><p>" + message + "</p><br/><a href='" + backUrl + "'>Go Back</a></div></body></html>");
    }
%>
<%
    // This is a processing page, so no HTML should be outputted unless there's an error.
    
    String value = request.getParameter("value");
    if (value == null) {
        showError(out, "An unexpected error occurred (No action specified).", "index.jsp");
        return;
    }

    try {
        // =================================================================
        //  Handles ADMIN LOGIN
        // =================================================================
        if (value.equalsIgnoreCase("adminlogin")) {
            String username = request.getParameter("adminid");
            String password = request.getParameter("pass");

            // SECURE: Use PreparedStatement to prevent SQL Injection.
            String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";
            
            // IMPORTANT: In a real-world application, you would not compare plain text passwords.
            // You should hash the password provided by the user and compare it to the hashed password in the database.
            // Example: if (BCrypt.checkpw(password, hashedPasswordFromDB)) { ... }

            PreparedStatement pstmt = connection.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                // CORRECT: Use session scope for the logged-in admin.
                session.setAttribute("admin", username);
                response.sendRedirect("A_Main.jsp");
            } else {
                response.sendRedirect("A_Wrong_Login.jsp");
            }
        }
        
        // =================================================================
        //  Handles USER LOGIN
        // =================================================================
        else if (value.equalsIgnoreCase("userlogin")) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            // SECURE: Use PreparedStatement to prevent SQL Injection.
            String sql = "SELECT * FROM user WHERE username = ? AND password = ?";
            
            // IMPORTANT: Apply password hashing here as well.

            PreparedStatement pstmt = connection.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                String status = rs.getString("status");
                if ("Authorized".equalsIgnoreCase(status)) {
                    // CORRECT: Use session scope for the logged-in user.
                    session.setAttribute("uname", username);
                    response.sendRedirect("U_Main.jsp");
                } else {
                    showError(out, "You are not yet authorized by the Admin. Please wait.", "U_Login.jsp");
                }
            } else {
                response.sendRedirect("U_Wrong_Login.jsp");
            }
        }

        // =================================================================
        //  Handles USER STATUS aUTHORIZATION
        // =================================================================
        else if (value.equalsIgnoreCase("userstatus")) {
            int id = Integer.parseInt(request.getParameter("id"));

            // SECURE: Use PreparedStatement to prevent SQL Injection.
            String sql = "UPDATE user SET status='Authorized' WHERE id = ?";

            PreparedStatement pstmt = connection.prepareStatement(sql);
            pstmt.setInt(1, id);
            
            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                response.sendRedirect("A_AuthorizeUsers.jsp");
            } else {
                showError(out, "Permission not granted or user not found. Please try again.", "A_AuthorizeUsers.jsp");
            }
        }

    } catch (Exception e) {
        // Log the error for the developer to see. Never show raw errors to the user.
        // For example: application.log("An error occurred in Authentication.jsp", e);
        
        // Show a friendly, generic error message to the user.
        showError(out, "A database error occurred. Please contact the administrator.", "index.jsp");
    } finally {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException ex) {
                // Log this error as well
            }
        }
    }
%>