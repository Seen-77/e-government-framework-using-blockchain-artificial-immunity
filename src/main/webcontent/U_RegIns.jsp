<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration Status</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto:wght@400;700&display=swap" rel="stylesheet">

    <style>
        :root { --dark-blue: #003973; --light-gray: #f8f9fa; }
        body { background-color: var(--light-gray); font-family: 'Roboto', sans-serif; padding-top: 70px; display: flex; flex-direction: column; min-height: 100vh; }
        main { flex-grow: 1; display: flex; align-items: center; }
        h1, h2, h3, .navbar-brand { font-family: 'Poppins', sans-serif; }
        .navbar { background: linear-gradient(90deg, var(--dark-blue), #005f9e); }
        .status-card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); text-align: center; }
        .status-card p { font-size: 1.2rem; font-weight: bold; }
        .status-card a { display: inline-block; padding: 0.5rem 1.5rem; margin: 0.5rem; border-radius: 0.3rem; text-decoration: none; background-color: #0d6efd; color: white !important; }
        .status-card a[href="U_Register.jsp"] { background-color: #6c757d; }
        .footer { background-color: #222529; color: #ccc; padding: 50px 0; margin-top: auto; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">E-Gov Framework</a>
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.html">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="A_Login.jsp">Admin</a></li>
                <li class="nav-item"><a class="nav-link active" aria-current="page" href="U_Login.jsp">User</a></li>
            </ul>
        </div>
    </nav>

    <main class="container">
        <div class="row justify-content-center w-100">
            <div class="col-md-8 col-lg-6">
                <div class="card status-card">
                    <div class="card-body p-4 p-md-5">
                        
                        <%-- Your original backend script with the 'context' variable fixed --%>
                        <%@ include file="connect.jsp" %>
                        <%@ page import="java.io.*" %>
                        <%@ page import="java.util.*" %>
                        <%@ page import="com.oreilly.servlet.*" %>
                        <%
                            ArrayList list = new ArrayList();
                            
                            // FIX: Changed 'context' to the correct implicit object 'application'
                            String dirName = application.getRealPath("Gallery/");
                            
                            String paramname=null,uname="",pass="",email="",mno="",addr="",dob="",gender="",pincode="",location="",image=null,cloud=null,bin = "";
                                
                            FileInputStream fs=null;
                            
                            File file1 = null;	
                            
                            try {
                                MultipartRequest multi = new MultipartRequest(request, dirName,	10 * 1024 * 1024);	
                                
                                Enumeration params = multi.getParameterNames();
                                
                                while (params.hasMoreElements()) 
                                {
                                    paramname = (String) params.nextElement();
                                    
                                    if(paramname.equalsIgnoreCase("userid")) { uname=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("pass")) { pass=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("email")) { email=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("mobile")) { mno=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("address")) { addr=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("dob")) { dob=multi.getParameter(paramname); } 
                                    if(paramname.equalsIgnoreCase("gender")) { gender=multi.getParameter(paramname); }
                                    if(paramname.equalsIgnoreCase("loc")) { location=multi.getParameter(paramname); }
                                }
                                    
                                int f = 0;
                                Enumeration files = multi.getFileNames();	
                                while (files.hasMoreElements()) 
                                {
                                    paramname = (String) files.nextElement();
                                    
                                    if(paramname != null)
                                    {
                                        f = 1;
                                        image = multi.getFilesystemName(paramname);
                                        // FIX: Changed 'context' to the correct implicit object 'application'
                                        String fPath = application.getRealPath("Gallery\\"+image);
                                        file1 = new File(fPath);
                                        fs = new FileInputStream(file1);
                                        list.add(fs);
                                    
                                        String ss=fPath;
                                        FileInputStream fis = new FileInputStream(ss);
                                        StringBuffer sb1=new StringBuffer();
                                        int i = 0;
                                        while ((i = fis.read()) != -1) 
                                        {
                                            if (i != -1)
                                             {
                                                String hex = Integer.toHexString(i);
                                                sb1.append(hex);
                                                String binFragment = "";
                                                int iHex;
                                                for(int i1= 0; i1 < hex.length(); i1++)
                                                {
                                                    iHex = Integer.parseInt(""+hex.charAt(i1),16);
                                                    binFragment = Integer.toBinaryString(iHex);
                                                    while(binFragment.length() < 4) { binFragment = "0" + binFragment; }
                                                    bin += binFragment;
                                                }
                                            }	
                                        }
                                    }		
                                }
                                
                                FileInputStream fs1 = null;
                                
                                if(uname.equals("")||pass.equals("")||email.equals("")||mno.equals("")||addr.equals("")||gender.equals("--Select--")|dob.equals(""))
                                {			
                                  %>
                                    <p>Please enter all the details.</p>
                                    <a href="U_Register.jsp">Back</a>
                                  <%
                                }
                                else
                                {
                                    String query1="select * from user  where username='"+uname+"' "; 
                                    Statement st1=connection.createStatement();
                                    ResultSet rs1=st1.executeQuery(query1);
                                    
                                    if ( rs1.next() ) {
                                  %>
                                    <p>User Name Already Exists.</p>
                                    <a href="U_Register.jsp">Back</a>
                                  <%
                                    } else {
                                        String status = "Waiting";
                                        String acc="Normal";
                                        PreparedStatement ps=connection.prepareStatement("insert into user(username,password,email,mobile,dob,gender,address,location,status,acctype,image) values(?,?,?,?,?,?,?,?,?,?,?)");
                                        ps.setString(1,uname);
                                        ps.setString(2,pass);
                                        ps.setString(3,email);	
                                        ps.setString(4,mno);
                                        ps.setString(5,dob);
                                        ps.setString(6,gender);
                                        ps.setString(7,addr);
                                        ps.setString(8,location);
                                        ps.setString(9,status);
                                        ps.setString(10,acc);
                                        ps.setBinaryStream(11, (InputStream)fs, (int)(file1.length()));	
                                        if(f == 0) ps.setObject(8,null);
                                        else if(f == 12) {
                                            fs1 = (FileInputStream)list.get(0);
                                            ps.setBinaryStream(8,fs1,fs1.available());
                                        }	
                                        int x=ps.executeUpdate();
                                        if(x>0) {
                                  %>
                                    <p>Registration Successful!</p>
                                    <div>
                                      <a href="U_Register.jsp">Back</a>
                                      <a href="U_Login.jsp">Login</a>
                                    </div>
                                  <%
                                        }
                                    }
                                }
                            } catch (Exception e) {
                                out.println(e);
                            }
                        %>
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
</body>
</html>