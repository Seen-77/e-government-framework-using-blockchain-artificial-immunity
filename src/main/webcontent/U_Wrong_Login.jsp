<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login Failed</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --dark-blue: #003973;
        }
        body {
            font-family: 'Roboto', sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            padding-top: 70px; /* For fixed navbar */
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
        .error-container {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #eef2f3;
            background: linear-gradient(to right, #eef2f3, #d7e1ec);
            padding: 2rem 0;
        }
        .error-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            max-width: 450px;
            width: 100%;
        }
        .error-icon {
            font-size: 4rem;
            color: #dc3545; /* Bootstrap's danger color */
        }
        .footer {
            background-color: #222529;
            color: #ccc;
            padding: 2rem 0;
            margin-top: auto;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">E-Gov Framework</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="A_Login.jsp">Admin</a></li>
                    <li class="nav-item"><a class="nav-link active" aria-current="page" href="U_Login.jsp">User</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <main class="error-container">
        <div class="card error-card p-4">
            <div class="card-body text-center">
                <div class="error-icon mb-3">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <h2 class="card-title mb-2">Login Failed</h2>
                <p class="text-muted">The username or password you entered is incorrect. Please check your credentials and try again.</p>
                
                <div class="d-grid gap-2 mt-4">
                    <a href="U_Login.jsp" class="btn btn-primary btn-lg">Try Again</a>
                    <a href="index.html" class="btn btn-outline-secondary">Back to Homepage</a>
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