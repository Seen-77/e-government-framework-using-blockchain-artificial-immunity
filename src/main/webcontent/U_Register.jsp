<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">

    <style>
        :root { --dark-blue: #003973; }
        body { font-family: 'Roboto', sans-serif; display: flex; flex-direction: column; min-height: 100vh; padding-top: 70px; }
        main { flex-grow: 1; }
        h1, h2, h3, .navbar-brand { font-family: 'Poppins', sans-serif; }
        .navbar { background: linear-gradient(90deg, var(--dark-blue), #005f9e); }
        .register-container { flex-grow: 1; display: flex; align-items: center; justify-content: center; background: #eef2f3; padding: 3rem 0; }
        .register-card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); width: 100%; max-width: 600px; }
        .footer { background-color: #222529; color: #ccc; padding: 2rem 0; margin-top: auto; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.html">E-Gov Framework</a>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="A_Login.jsp">Admin</a></li>
                    <li class="nav-item"><a class="nav-link active" aria-current="page" href="U_Login.jsp">User</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <main class="register-container">
        <div class="card register-card p-4">
            <div class="card-body">
                <h2 class="card-title text-center mb-4">Create a New Account</h2>
                
                <form name="s" action="U_RegIns.jsp" method="post" enctype="multipart/form-data">
                    
                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="userid" name="userid" placeholder="User Name" required>
                        <label for="userid"><i class="bi bi-person-fill"></i> User Name</label>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="password" class="form-control" id="pass" name="pass" placeholder="Password" required pattern="(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{8,}" title="Must contain at least one number and one uppercase and lowercase letter, one special character, and at least 8 or more characters">
                        <label for="pass"><i class="bi bi-shield-lock-fill"></i> Password</label>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email Address" required>
                        <label for="email"><i class="bi bi-envelope-fill"></i> Email Address</label>
                    </div>
                    
                    <div class="row g-2">
                        <div class="col-md">
                            <div class="form-floating mb-3">
                                <input type="tel" class="form-control" id="mobile" name="mobile" placeholder="Mobile Number" required pattern="[0-9]{10}" title="Please enter a 10-digit mobile number">
                                <label for="mobile"><i class="bi bi-phone-fill"></i> Mobile Number</label>
                            </div>
                        </div>
 						 <div class="col-md">
                             <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="dob" name="dob" placeholder="Date of Birth" required>
                                <label for="dob"><i class="bi bi-calendar-event-fill"></i> Date of Birth</label>
                                <div class="form-text">Tip: Click the month or year to change them quickly.</div>
                            </div>
                        </div>
                    </div>

                    <div class="form-floating mb-3">
                        <textarea class="form-control" placeholder="Address" id="address" name="address" style="height: 100px" required></textarea>
                        <label for="address"><i class="bi bi-geo-alt-fill"></i> Address</label>
                    </div>

                    <div class="row g-2">
                         <div class="col-md">
                            <div class="form-floating mb-3">
                                <select class="form-select" id="gender" name="gender" required>
                                    <option selected disabled value="">-- Select --</option>
                                    <option>MALE</option>
                                    <option>FEMALE</option>
                                </select>
                                <label for="gender"><i class="bi bi-gender-ambiguous"></i> Gender</label>
                            </div>
                        </div>
                        <div class="col-md">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="loc" name="loc" placeholder="Location / City" required>
                                <label for="loc"><i class="bi bi-pin-map-fill"></i> Location / City</label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="pic" class="form-label"><i class="bi bi-image-fill"></i> Profile Picture</label>
                        <input class="form-control" type="file" id="pic" name="pic" required>
                    </div>

                    <div class="d-grid mt-4">
                        <button class="btn btn-primary btn-lg" type="submit">Register</button>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <footer class="footer">
        <div class="container text-center">
             <p>&copy; 2025 E-Government Framework Project. All Rights Reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
    <script>
        // Initialize the modern date picker
        flatpickr("#dob", {
            dateFormat: "Y-m-d", // The format sent to the server
            maxDate: "today",    // Users cannot select a future date for DOB
            altInput: true,      // Shows a more human-friendly date format to the user
            altFormat: "F j, Y",
        });
    </script>

</body>
</html>