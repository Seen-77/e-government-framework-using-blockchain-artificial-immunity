<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile of <%= request.getParameter("uname") %></title>
    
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
        }
        h1, h2, h3, .navbar-brand {
            font-family: 'Poppins', sans-serif;
        }
        .navbar {
            background: linear-gradient(90deg, var(--dark-blue), #005f9e);
            box-shadow: 0 2px 10px rgba(0,0,0,0.15);
        }
        .page-header {
            background-color: #ffffff;
            padding: 2rem 0;
            margin-bottom: 2.5rem;
            border-bottom: 1px solid #dee2e6;
        }
        .profile-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }
        .profile-image {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 50%;
            border: 5px solid #fff;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .details-list .list-group-item {
            border: none;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            align-items: center;
        }
        .details-list .list-group-item strong {
            flex-basis: 150px;
        }
        .details-list .bi {
            margin-right: 1rem;
            color: var(--primary-color);
        }
        .footer {
            background-color: #222529;
            color: #ccc;
            padding: 50px 0;
            margin-top: 50px;
        }
    </style>
</head>
<body>
    <%@ include file="connect.jsp" %>
    <%
        // Fetch the username from the request parameter
        String user1 = request.getParameter("uname");
    %>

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
                <h2 class="mb-0">User Profile: <%= user1 %></h2>
                <a href="A_Main.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to Dashboard</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="card profile-card p-4">
            <div class="row">
                <%
                    String s1, s2, s3, s4, s5, s6, s7;
                    int i = 0;
                    try {
                        String query = "select * from user where username='" + user1 + "'";
                        Statement st = connection.createStatement();
                        ResultSet rs = st.executeQuery(query);
                        if (rs.next()) {
                            i = rs.getInt(1);
                            s1 = rs.getString(2);
                            s2 = rs.getString(4);
                            s3 = rs.getString(5);
                            s4 = rs.getString(6);
                            s5 = rs.getString(7);
                            s6 = rs.getString(8);
                            s7 = rs.getString(11);
                %>
                <div class="col-md-4 text-center">
                    <img src="images.jsp?id=<%=i%>&value=user" class="profile-image mb-3" alt="Profile Picture">
                    <h3><%= s1 %></h3>
                    <p class="text-muted"><%= s7 %></p>
                </div>

                <div class="col-md-8">
                    <h4 class="mb-4">Account Details</h4>
                    <ul class="list-group list-group-flush details-list">
                        <li class="list-group-item">
                            <i class="bi bi-envelope-fill"></i><strong>E-Mail</strong><span><%= s2 %></span>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-phone-fill"></i><strong>Mobile</strong><span><%= s3 %></span>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-calendar-event-fill"></i><strong>Date of Birth</strong><span><%= s5 %></span>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-gender-ambiguous"></i><strong>Gender</strong><span><%= s6 %></span>
                        </li>
                        <li class="list-group-item">
                            <i class="bi bi-geo-alt-fill"></i><strong>Address</strong><span><%= s4 %></span>
                        </li>
                    </ul>
                </div>
                <%
                        } else {
                            out.println("<div class='col-12'><div class='alert alert-warning'>User not found.</div></div>");
                        }
                        connection.close();
                    } catch (Exception e) {
                        out.println("<div class='col-12'><div class='alert alert-danger'>An error occurred: " + e.getMessage() + "</div></div>");
                    }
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