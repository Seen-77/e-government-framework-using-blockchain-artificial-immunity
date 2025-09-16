<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin | View All Datasets</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --dark-blue: #003973;
            --primary-color: #0d6efd;
            --light-gray: #f8f9fa;
        }
        body {
            background-color: var(--light-gray);
            font-family: 'Roboto', sans-serif;
            padding-top: 70px;
            
            /* --- FIX: STICKY FOOTER SETUP --- */
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        main {
             /* This tells the main content to grow and fill available space */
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
        .accordion-button {
            font-weight: bold;
        }
        .accordion-button .hash-code {
            font-family: monospace;
            font-size: 0.9em;
            color: #6c757d;
            margin-left: 1rem;
        }
        .table-sm td, .table-sm th {
            font-size: 0.85rem;
        }
        .url-cell {
            max-width: 250px;
            word-wrap: break-word;
        }
        .footer {
            background-color: #222529;
            color: #ccc;
            padding: 50px 0;
            
            /* --- FIX: THIS PUSHES THE FOOTER TO THE BOTTOM --- */
            margin-top: auto;
        }
    </style>
</head>
<body>
    <%@ include file="connect.jsp" %>
    <%@ page import="java.io.*, java.util.*, java.util.Date, com.oreilly.servlet.*, java.text.SimpleDateFormat, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, java.security.KeyPairGenerator,java.security.KeyPair,java.security.Key, org.bouncycastle.util.encoders.Base64, java.sql.*" %>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="A_Main.jsp">E-Gov Admin Panel</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="A_Main.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link btn btn-outline-light" href="A_Login.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="page-header">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <h2 class="mb-0">View All Datasets (Blockchain)</h2>
                <a href="A_Main.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to Dashboard</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="accordion" id="blockchainAccordion">
            <%
                String s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, hsign, s111;
                int i = 0;
                int blockCounter = 0;

                try {
                    String str1 = "select distinct(hcode) from datasets";
                    Statement st1 = connection.createStatement();
                    ResultSet rs1 = st1.executeQuery(str1);
                    if (!rs1.isBeforeFirst() ) {
                        out.println("<div class='alert alert-info'>No datasets found in the blockchain.</div>");
                    }
                    while (rs1.next()) {
                        hsign = rs1.getString(1);
                        blockCounter++;
            %>
            <div class="accordion-item">
                <h2 class="accordion-header" id="heading<%= blockCounter %>">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse<%= blockCounter %>" aria-expanded="false" aria-controls="collapse<%= blockCounter %>">
                        <i class="bi bi-box-fill me-2"></i> Block Details <span class="hash-code">(Hash: <%= hsign %>)</span>
                    </button>
                </h2>
                <div id="collapse<%= blockCounter %>" class="accordion-collapse collapse" aria-labelledby="heading<%= blockCounter %>" data-bs-parent="#blockchainAccordion">
                    <div class="accordion-body">
                        <%
                            String query = "select * from datasets where hcode = '" + hsign + "' ";
                            Statement st = connection.createStatement();
                            ResultSet rs = st.executeQuery(query);
                            String threatName = "";
                            if(rs.next()) {
                                threatName = rs.getString(9);
                                rs.beforeFirst();
                            }
                        %>
                        <h5 class="mb-3">Cyber Threat Name: <span class="text-danger"><%= threatName %></span></h5>
                        <div class="table-responsive">
                            <table class="table table-sm table-striped table-bordered">
                                <thead class="table-dark">
                                    <tr>
                                        <th>URL ID</th>
                                        <th class="url-cell">URL</th>
                                        <th>Source IP</th>
                                        <th>Source Port</th>
                                        <th>Dest. IP</th>
                                        <th>Dest. Port</th>
                                        <th>Timestamp</th>
                                        <th>Attack Type</th>
                                        <th>Gov. Classify</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        while (rs.next()) {
                                            i = rs.getInt(1);
                                            s1 = rs.getString(2);
                                            s2 = rs.getString(3);
                                            s3 = rs.getString(4);
                                            s4 = rs.getString(5);
                                            s5 = rs.getString(6);
                                            s6 = rs.getString(7);
                                            s7 = rs.getString(8);
                                            s10 = rs.getString(11);
                                    %>
                                    <tr>
                                        <td><%= i %></td>
                                        <td class="url-cell"><%= s1 %></td>
                                        <td><%= s2 %></td>
                                        <td><%= s3 %></td>
                                        <td><%= s4 %></td>
                                        <td><%= s5 %></td>
                                        <td><%= s6 %></td>
                                        <td><%= s7 %></td>
                                        <td><%= s10 %></td>
                                    </tr>
                                    <%
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <%
                    }
                    connection.close();
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>An error occurred: " + e.getMessage() + "</div>");
                }
            %>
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