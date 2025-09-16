<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin | Authorize Users</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #0d6efd;
            --dark-blue: #003973;
            --light-gray: #f8f9fa;
            --text-color: #333;
        }

        body {
            background-color: var(--light-gray);
            font-family: 'Roboto', sans-serif;
            color: var(--text-color);
            padding-top: 70px; /* Adjusted for fixed navbar */
        }

        h1, h2, h3, h4, h5, h6, .navbar-brand {
            font-family: 'Poppins', sans-serif;
        }

        .navbar {
            background: linear-gradient(90deg, var(--dark-blue), #005f9e);
            box-shadow: 0 2px 10px rgba(0,0,0,0.15);
        }
        
        .page-header {
            background-color: #ffffff;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-bottom: 1px solid #dee2e6;
        }

        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
        }

        .table thead {
            background-color: #343a40;
            color: #ffffff;
        }
        
        .table img.user-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 50%;
        }
        
        .table td {
            vertical-align: middle;
        }
        
        .footer { background-color: #222529; color: #ccc; padding: 50px 0; margin-top: 50px;}
        .footer h5 { color: #fff; margin-bottom: 1.5rem; }
        .footer a { color: #ccc; text-decoration: none; transition: color 0.3s ease; }
        .footer a:hover { color: #fff; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">E-Gov Framework</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                    <li class="nav-item"><a class="nav-link active" aria-current="page" href="A_Main.jsp">Admin</a></li>
                    <li class="nav-item"><a class="nav-link" href="U_Login.jsp">User</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="page-header">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center">
                <h2 class="mb-0">User Authorization</h2>
                <a href="A_Main.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to Admin Main</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">User Image</th>
                                <th scope="col">User Name</th>
                                <th scope="col">Email</th>
                                <th scope="col">Mobile</th>
                                <th scope="col">Address</th>
                                <th scope="col">Account Type</th>
                                <th scope="col" class="text-center">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%@ include file="connect.jsp" %>
                            <%
                                String s1, s2, s3, s4, s5, s6, s7;
                                int i = 0;
                                try {
                                    String query = "select * from user";
                                    Statement st = connection.createStatement();
                                    ResultSet rs = st.executeQuery(query);
                                    while (rs.next()) {
                                        i = rs.getInt(1);
                                        s1 = rs.getString(2);
                                        s2 = rs.getString(4);
                                        s6 = rs.getString(5);
                                        s3 = rs.getString("address");
                                        s4 = rs.getString(9);
                                        s5 = rs.getString(11);
                            %>
                            <tr>
                                <th scope="row"><%= i %></th>
                                <td>
                                    <img src="images.jsp?value=user&id=<%=i%>" class="user-image" alt="User Image">
                                </td>
                                <td><%= s1 %></td>
                                <td><%= s2 %></td>
                                <td><%= s6 %></td>
                                <td><%= s3 %></td>
                                <td><%= s5 %></td>
                                <td class="text-center">
                                    <%
                                        if (s4.equalsIgnoreCase("waiting")) {
                                    %>
                                    <a href="Authentication.jsp?value=userstatus&id=<%=i%>" class="btn btn-warning btn-sm">
                                        <i class="bi bi-check-circle"></i> Authorize
                                    </a>
                                    <%
                                        } else {
                                    %>
                                    <span class="badge bg-success">Authorized</span>
                                    <%
                                        }
                                    %>
                                </td>
                            </tr>
                            <%
                                    }
                                    connection.close();
                                } catch (Exception e) {
                                    out.println(e);
                                }
                            %>
                        </tbody>
                    </table>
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