<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    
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
            
            /* --- THE FIX: Pushes content down from under the fixed navbar --- */
            padding-top: 70px; 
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
        .login-container {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #eef2f3;
            background: linear-gradient(to right, #eef2f3, #d7e1ec);
            padding: 2rem 0;
            width: 100%; /* Ensure the container takes full width */
        }
        .login-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            max-width: 450px;
            width: 100%;
        }
        .login-card-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            margin: -60px auto 20px;
            display: block;
            border: 4px solid #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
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

    <main class="login-container">
        <div class="card login-card p-4">
            <img src="images/Login.png" alt="User Login Icon" class="login-card-img">
            <div class="card-body text-center">
                <h2 class="card-title mb-2">User Login</h2>
                <p class="text-muted mb-4">Welcome back! Please enter your details.</p>
                
                <form name="s" action="Authentication.jsp?value=<%="userlogin"%>" method="post">
                    
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="username" name="username" placeholder="User Name" required>
                        <label for="username"><i class="bi bi-person-fill"></i> User Name</label>
                    </div>
                    
                    <div class="form-floating mb-4">
                        <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                        <label for="password"><i class="bi bi-shield-lock-fill"></i> Password</label>
                    </div>

                    <div class="d-grid gap-2">
                        <button class="btn btn-primary btn-lg" type="submit">Login</button>
                        <button class="btn btn-outline-secondary" type="reset">Reset</button>
                    </div>
                    
                </form>
                
                <div class="mt-4">
                    <p class="text-muted">New User? <a href="U_Register.jsp">Register here</a></p>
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