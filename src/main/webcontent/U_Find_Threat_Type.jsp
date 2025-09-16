<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User | Find Threat Type</title>
    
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
                <h2 class="mb-0">Find Threat Type by Details</h2>
                <a href="U_Main.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Back to User Dashboard</a>
            </div>
        </div>
    </div>

    <main class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-body p-4 p-md-5">
                        <h3 class="card-title mb-4">Enter Request Details</h3>
                        
                        <form name="s" action="U_Find_Threat_Type1.jsp" method="post">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="urlid" name="urlid" placeholder="URL ID" required>
                                <label for="urlid"><i class="bi bi-hash"></i> URL ID</label>
                            </div>

                            <div class="form-floating mb-3">
                                <textarea class="form-control" placeholder="Enter URL" id="URL" name="URL" style="height: 100px" required></textarea>
                                <label for="URL"><i class="bi bi-link-45deg"></i> URL</label>
                            </div>

                            <div class="row g-2">
                                <div class="col-md">
                                    <div class="form-floating mb-3">
                                        <input type="text" class="form-control" id="Source_IP" name="Source_IP" placeholder="Source IP" required>
                                        <label for="Source_IP"><i class="bi bi-pc-display-horizontal"></i> Source IP</label>
                                    </div>
                                </div>
                                <div class="col-md">
                                    <div class="form-floating mb-3">
                                        <input type="text" class="form-control" id="Source_Port" name="Source_Port" placeholder="Source Port" required>
                                        <label for="Source_Port"><i class="bi bi-ethernet"></i> Source Port</label>
                                    </div>
                                </div>
                            </div>

                             <div class="row g-2">
                                <div class="col-md">
                                    <div class="form-floating mb-3">
                                        <input type="text" class="form-control" id="Destination_IP" name="Destination_IP" placeholder="Destination IP" required>
                                        <label for="Destination_IP"><i class="bi bi-server"></i> Destination IP</label>
                                    </div>
                                </div>
                                <div class="col-md">
                                    <div class="form-floating mb-3">
                                        <input type="text" class="form-control" id="Destination_Port" name="Destination_Port" placeholder="Destination Port" required>
                                        <label for="Destination_Port"><i class="bi bi-ethernet"></i> Destination Port</label>
                                    </div>
                                </div>
                            </div>

                            <div class="d-grid mt-3">
                                <button type="submit" class="btn btn-primary btn-lg">Find Threat Type</button>
                            </div>
                        </form>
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