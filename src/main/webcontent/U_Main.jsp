<%
    // Security Check: Redirect to login if user is not logged in.
    if (session.getAttribute("uname") == null) {
        response.sendRedirect("U_Login.jsp");
        return; // Stop processing the rest of the page
    }
    String username = (String) session.getAttribute("uname");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    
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
            padding: 2.5rem 0;
            margin-bottom: 2.5rem;
            border-bottom: 1px solid #dee2e6;
        }
        .dashboard-card {
            text-decoration: none;
            color: inherit;
            display: block;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .dashboard-card .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
            height: 100%;
        }
        .dashboard-card:hover {
            transform: translateY(-8px);
        }
        .dashboard-card .card-body {
            text-align: center;
            padding: 2rem;
        }
        .dashboard-card .card-icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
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
    <%@ include file="connect.jsp" %>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="U_Main.jsp">E-Gov User Portal</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" aria-current="page" href="U_Main.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="U_Profile.jsp">My Profile</a></li>
                    <li class="nav-item"><a class="nav-link btn btn-outline-light" href="U_Login.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="page-header">
        <div class="container">
            <h2 class="display-5">Welcome, <%= username %>!</h2>
            <p class="lead text-muted">Manage your account and activities from this dashboard.</p>
        </div>
    </div>

    <main class="container">
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <a href="U_Profile.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-person-circle"></i></div>
                            <h5 class="card-title">My Profile</h5>
                            <p class="card-text">View and manage your personal information and account details.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-md-6 col-lg-4">
                <a href="U_Upload_Datasets.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-cloud-upload-fill"></i></div>
                            <h5 class="card-title">Upload Datasets</h5>
                            <p class="card-text">Upload new datasets for processing and analysis by the system.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-md-6 col-lg-4">
                <a href="U_Find_Cyber_Threat_Type_Results_By_Hashcode.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-search"></i></div>
                            <h5 class="card-title">Find by Threat Type</h5>
                            <p class="card-text">Search for cyber threat results by selecting a specific threat type.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-md-6 col-lg-4">
                <a href="U_Find_Threat_Type.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-braces-asterisk"></i></div>
                            <h5 class="card-title">Find by Details</h5>
                            <p class="card-text">Find a specific threat type by entering detailed request information.</p>
                        </div>
                    </div>
                </a>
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