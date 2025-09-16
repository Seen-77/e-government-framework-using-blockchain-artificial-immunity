<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">
	
	<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>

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
            margin-top: 50px;
        }
    </style>
</head>
<body>
	<%
		// Formatter for the date display
		SimpleDateFormat formatter = new SimpleDateFormat("EEEE, MMMM dd, yyyy");
		String today = formatter.format(new Date());
	%>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="A_Main.jsp">E-Gov Admin Panel</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" aria-current="page" href="A_Main.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="A_AuthorizeUsers.jsp">Users</a></li>
                    <li class="nav-item"><a class="nav-link btn btn-outline-light" href="A_Login.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="page-header">
        <div class="container">
            <h2 class="display-5">Welcome, Admin!</h2>
            <p class="lead text-muted">Today is <%= today %>. Manage your application from this central dashboard.</p>
        </div>
    </div>

    <main class="container">
        <h3 class="mb-4">Core Management</h3>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <a href="A_AuthorizeUsers.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-people-fill"></i></div>
                            <h5 class="card-title">Authorize Users</h5>
                            <p class="card-text">View all registered users and grant them application access.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-md-6 col-lg-4">
                <a href="A_View_All_Datasets.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-stack"></i></div>
                            <h5 class="card-title">View Datasets</h5>
                            <p class="card-text">Access and review all datasets stored in the system.</p>
                        </div>
                    </div>
                </a>
            </div>
        </div>

        <hr class="my-5">

        <h3 class="mb-4">Blockchain Analytics</h3>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <a href="A_View_All_Cyber_Threat_By_Blockchain.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-shield-check"></i></div>
                            <h5 class="card-title">Cyber Threats</h5>
                            <p class="card-text">View all cyber threats as identified by the Blockchain.</p>
                        </div>
                    </div>
                </a>
            </div>
            <div class="col-md-6 col-lg-4">
                <a href="A_View_All_Gov_Classify_Type_By_Blockchain.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-tags-fill"></i></div>
                            <h5 class="card-title">Gov Classify Types</h5>
                            <p class="card-text">View government classification types recorded on the Blockchain.</p>
                        </div>
                    </div>
                </a>
            </div>
        </div>
		
		<hr class="my-5">
		
		<h3 class="mb-4">Reports & Results</h3>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <a href="A_View_All_Cyber_Threat_Results.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-bar-chart-line-fill"></i></div>
                            <h5 class="card-title">Threat Results</h5>
                            <p class="card-text">Analyze the final results of all cyber threat detections.</p>
                        </div>
                    </div>
                </a>
            </div>
			<div class="col-md-6 col-lg-4">
                <a href="A_View_All_Gov_Classify_Type_Results.jsp" class="dashboard-card">
                    <div class="card">
                        <div class="card-body">
                            <div class="card-icon"><i class="bi bi-pie-chart-fill"></i></div>
                            <h5 class="card-title">Classification Results</h5>
                            <p class="card-text">Review the results for all government classification types.</p>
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