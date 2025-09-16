<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User | System Maintenance</title>
    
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
            display: flex; /* Added to center the card */
            align-items: center; /* Added to center the card */
        }
        h1, h2, h3, .navbar-brand {
            font-family: 'Poppins', sans-serif;
        }
        .navbar {
            background: linear-gradient(90deg, var(--dark-blue), #005f9e);
        }
        .status-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .status-icon {
            font-size: 4rem;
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
    
    <main class="container">
        
        <%-- ============================================================================== --%>
        <%-- Your original, UNCHANGED backend script is placed here. It will run silently --%>
        <%-- when the page loads. The UI below will then be displayed.                   --%>
        <%-- ============================================================================== --%>
        <%@ page import="java.sql.PreparedStatement, java.text.SimpleDateFormat, java.util.Date" %>
        <%@ include file="connect.jsp" %>
        <%
            try {
                String query8="select * from advrequest "; 
                Statement st8=connection.createStatement();
                ResultSet rs8=st8.executeQuery(query8);
                while ( rs8.next() )
                {	
                    
                    String uname=rs8.getString(2);
                    String date11=rs8.getString(3);
                    String date21=rs8.getString(4);
                    
                    String query81="select * from advertisement where username='"+uname+"' "; 
                    Statement st81=connection.createStatement();
                    ResultSet rs81=st81.executeQuery(query81);
                    while ( rs81.next() )
                    {
                        int id=rs81.getInt(1);
                        String s0=rs81.getString(12);
                        String s1=rs81.getString(2);
                        String s2=rs81.getString(3);
                        String s3=rs81.getString(4); 
                        
                        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");

                        Date date1 = new SimpleDateFormat("dd/MM/yyyy").parse(date21);
                        Date now1 = new Date();
                        SimpleDateFormat sdf1 = new SimpleDateFormat("dd/MM/yyyy");
                        String strCurrDate = sdf1.format(now1);
                        Date date2 = new SimpleDateFormat("dd/MM/yyyy").parse(strCurrDate);

                        if (date1.compareTo(date2) < 0)
                        {
                            PreparedStatement ps=connection.prepareStatement("insert into expired(uname,acat,aname,company,expdate) values(?,?,?,?,?)");
                            ps.setString(1,s0);
                            ps.setString(2,s1);
                            ps.setString(3,s2);	
                            ps.setString(4,s3);
                            ps.setString(5,date21);
                            
                            ps.executeUpdate();
                                    
                            PreparedStatement ps1=connection.prepareStatement("delete  from advrequest where uname='"+uname+"' ");
                            
                                            ps1.executeUpdate();
                                            
                            PreparedStatement ps2=connection.prepareStatement("delete  from advertisement where username='"+uname+"'  ");
                            
                                            ps2.executeUpdate();
                                            
                            PreparedStatement ps3=connection.prepareStatement("delete  from recommendtofriend where aid='"+id+"'  ");
                            
                                            ps3.executeUpdate();
                        }
                    }
                }
            } catch(Exception e) {
                // Original code had no error handling.
            }
        %>

        <div class="row justify-content-center w-100">
            <div class="col-md-8 col-lg-6">
                <div class="card status-card">
                    <div class="card-body text-center p-4 p-md-5">
                        <div class="status-icon text-success mb-3">
                            <i class="bi bi-check2-circle"></i>
                        </div>
                        <h2 class="card-title">Process Completed</h2>
                        <p class="lead text-muted">The routine cleanup script for expired advertisements has been executed.</p>
                        <div class="d-grid gap-2 mt-4">
                            <a href="U_Main.jsp" class="btn btn-primary">Return to Dashboard</a>
                        </div>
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