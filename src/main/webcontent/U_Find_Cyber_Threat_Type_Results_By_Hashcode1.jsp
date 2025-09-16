<%@ page import="java.sql.*, java.io.*, java.util.*" %>
<%@ page import="java.security.MessageDigest" %>
<%@ page import="java.math.BigInteger" %>
<%@ include file="connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User | Find Cyber Threat Results</title>
    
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
                <h2 class="mb-0">Find Cyber Threat Results</h2>
                <a href="U_Main.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to User Dashboard</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="card">
                    <div class="card-body p-4">
                        <h4 class="card-title mb-4">Select a Threat Type</h4>
                        
                        <form name="s" action="U_Find_Cyber_Threat_Type_Results_By_Hashcode1.jsp" method="post">
                            <div class="row g-2 align-items-center">
                                <div class="col">
                                    <select class="form-select" name="type">
                                        <option selected disabled>--- Select a Type ---</option>
                                        <option value="Malware">Malware</option>
                                        <option value="Dos">Dos</option>
                                        <option value="Worms">Worms</option>
                                        <option value="cyber attack">Cyber Attack</option>
                                    </select>
                                </div>
                                <div class="col-auto">
                                    <button type="submit" class="btn btn-primary">Find Results</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <%-- This section now contains the secure logic to fetch and display results --%>
                <%
                    String selectedType = request.getParameter("type");
                    if (selectedType != null && !selectedType.equals("--- Select a Type ---")) {
                        
                        ResultSet rs = null;
                        PreparedStatement pstmt = null;

                        try {
                            // SECURE & EFFICIENT: Hash the type in memory without writing to a file.
                            MessageDigest md = MessageDigest.getInstance("SHA-256");
                            byte[] digest = md.digest(selectedType.getBytes("UTF-8"));
                            BigInteger bi = new BigInteger(1, digest);
                            String h1 = String.format("%064x", bi); // Format to 64 hex characters

                            // SECURE: Use PreparedStatement to prevent SQL Injection.
                            String query = "SELECT * FROM datasets WHERE hcode = ?";
                            pstmt = connection.prepareStatement(query);
                            pstmt.setString(1, h1);
                            rs = pstmt.executeQuery();
                %>
                <div class="card mt-4">
                    <div class="card-header">
                        <h4 class="mb-0">Results for: <span class="text-danger"><%= selectedType %></span></h4>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-bordered">
                                <thead class="table-dark">
                                    <tr>
                                        <th>URL ID</th>
                                        <th>URL</th>
                                        <th>Source IP</th>
                                        <th>Timestamp</th>
                                        <th>Attack Type</th>
                                        <th>Gov. Classify</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <%
                                    if (!rs.isBeforeFirst()) {
                                        out.println("<tr><td colspan='6' class='text-center'>No records found for this threat type.</td></tr>");
                                    }
                                    while (rs.next()) {
                                %>
                                    <tr>
                                        <td><%= rs.getInt(1) %></td>
                                        <td style="word-wrap: break-word;"><%= rs.getString(2) %></td>
                                        <td><%= rs.getString(3) %></td>
                                        <td><%= rs.getString(7) %></td>
                                        <td><%= rs.getString(8) %></td>
                                        <td><%= rs.getString(11) %></td>
                                    </tr>
                                <%
                                    } // End while loop
                                %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                <%
                        } catch (Exception e) {
                            out.println("<div class='alert alert-danger mt-4'>Error processing request: " + e.getMessage() + "</div>");
                        } finally {
                            if (rs != null) rs.close();
                            if (pstmt != null) pstmt.close();
                            if (connection != null) connection.close();
                        }
                    } // End if parameter exists
                %>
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