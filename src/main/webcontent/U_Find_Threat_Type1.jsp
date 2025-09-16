<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ include file="connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User | Threat Type Results</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --dark-blue: #003973;
            --light-gray: #f8f9fa;
        }
        body {
            background-color: var(--light-gray);
            font-family: 'Roboto', sans-serif;
            padding-top: 70px;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        main {
            flex-grow: 1;
        }
        h1, h2, h3, .navbar-brand {
            font-family: 'Poppins', sans-serif;
        }
        .navbar {
            background: linear-gradient(90deg, var(--dark-blue), #005f9e);
        }
        .page-header {
            background-color: #ffffff;
            padding: 2rem 0;
            margin-bottom: 2.5rem;
            border-bottom: 1px solid #dee2e6;
        }
        .result-card .card-body {
            text-align: center;
        }
        .result-icon {
            font-size: 4rem;
        }
        .footer {
            background-color: #222529;
            color: #ccc;
            padding: 50px 0;
            margin-top: auto;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="U_Main.jsp">E-Gov User Portal</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="U_Main.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link btn btn-outline-light" href="U_Login.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="page-header">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <h2 class="mb-0">Threat Analysis Results</h2>
                <a href="U_Find_Threat_Type.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to Form</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card result-card">
                    <div class="card-body p-4 p-md-5">
                        <%
                            // Retrieve form parameters
                            String urlid = request.getParameter("urlid");
                            String url = request.getParameter("URL");
                            String sourceIP = request.getParameter("Source_IP");
                            String destIP = request.getParameter("Destination_IP");

                            PreparedStatement pstmt = null;
                            ResultSet rs = null;

                            try {
                                // SECURE: Use PreparedStatement to prevent SQL Injection
                                String query = "SELECT * FROM datasets WHERE urlid = ? AND Source_IP = ? AND Destination_IP = ?";
                                pstmt = connection.prepareStatement(query);
                                pstmt.setString(1, urlid);
                                pstmt.setString(2, sourceIP);
                                pstmt.setString(3, destIP);

                                rs = pstmt.executeQuery();

                                if (rs.next()) {
                                    String threatType = rs.getString(9); // Assuming column 9 is the threat type/hcode
                        %>
                                    <div class="result-icon text-danger mb-3">
                                        <i class="bi bi-shield-exclamation-fill"></i>
                                    </div>
                                    <h3 class="card-title">Threat Detected</h3>
                                    <p class="lead text-muted">A potential threat has been identified based on the provided details.</p>
                                    <hr class="my-4">
                                    <h1 class="display-4 text-danger font-weight-bold"><%= threatType %></h1>
                        <%
                                } else {
                        %>
                                    <div class="result-icon text-success mb-3">
                                        <i class="bi bi-shield-check-fill"></i>
                                    </div>
                                    <h3 class="card-title">No Threat Found</h3>
                                    <p class="lead text-muted">No matching records were found for the provided details.</p>
                        <%
                                }
                            } catch (Exception e) {
                        %>
                                <div class="alert alert-danger">
                                    <strong>Error:</strong> An error occurred while processing your request. Please try again.
                                </div>
                        <%
                            } finally {
                                if (rs != null) rs.close();
                                if (pstmt != null) pstmt.close();
                                if (connection != null) connection.close();
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <footer class="footer">
        <div class="container text-center">
             <p>&copy; 2025 E-Government Framework Project. All Rights Reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>