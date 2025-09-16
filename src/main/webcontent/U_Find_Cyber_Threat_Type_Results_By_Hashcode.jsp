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
    <%@ include file="connect.jsp" %>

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
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-body p-4">
                        <h4 class="card-title mb-4">Select a Threat Type</h4>
                        
                        <form name="s" action="U_Find_Cyber_Threat_Type_Results_By_Hashcode1.jsp" method="post">
                            <div class="mb-3">
                                <label for="threatType" class="form-label">Select a threat type to view the associated results:</label>
                                <select class="form-select" id="threatType" name="type">
                                    <option selected disabled>--- Select a Type ---</option>
                                    <option>Malware</option>
                                    <option>Dos</option>
                                    <option>Worms</option>
                                    <option>cyber attack</option>
                                </select>
                            </div>
                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary">Find Results</button>
                            </div>
                        </form>
                    </div>
                </div>

                <%--
                    This section checks if the form has been submitted.
                    If it has, you can place your Java code here to fetch and display the results.
                --%>
                <%
                    String selectedType = request.getParameter("type");
                    if (selectedType != null && !selectedType.equals("--- Select a Type ---")) {
                %>
                <div class="card mt-4">
                    <div class="card-header">
                        <h4 class="mb-0">Results for: <span class="text-danger"><%= selectedType %></span></h4>
                    </div>
                    <div class="card-body">
                        
                        <p>This is where you would display the results table for the selected threat type.</p>

                    </div>
                </div>
                <%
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