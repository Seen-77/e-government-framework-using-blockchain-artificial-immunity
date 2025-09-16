<%@ page import="com.oreilly.servlet.MultipartRequest, java.io.*, java.util.*, java.sql.*" %>
<%@ page import="java.security.MessageDigest, java.math.BigInteger" %>
<%@ page import="org.apache.poi.hssf.usermodel.HSSFWorkbook, org.apache.poi.poifs.filesystem.POIFSFileSystem" %>
<%@ page import="org.apache.poi.ss.usermodel.Row, org.apache.poi.ss.usermodel.Sheet" %>
<%@ include file="connect.jsp" %>
<%!
    // Helper method to hash data securely in memory
    public String getHash(String data) throws java.security.NoSuchAlgorithmException, java.io.UnsupportedEncodingException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] digest = md.digest(data.getBytes("UTF-8"));
        BigInteger num = new BigInteger(1, digest);
        return String.format("%064x", num);
    }
%>
<%
    // --- Result variables ---
    String statusMessage = "";
    String statusType = "danger";
    int insertedRowCount = 0;

    try {
        // Correctly handle the multipart file upload
        ServletContext context = getServletContext();
        String dirName = context.getRealPath("uploads/");
        File uploadDir = new File(dirName);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        MultipartRequest multi = new MultipartRequest(request, dirName, 20 * 1024 * 1024);
        String filename = multi.getFilesystemName("fname");
        
        // UPDATED: Check for .xls extension
        if (filename == null || !filename.endsWith(".xls")) {
            throw new Exception("Invalid file. Please upload an Excel 97-2003 file (.xls format).");
        }

        File uploadedFile = new File(dirName, filename);
        FileInputStream input = new FileInputStream(uploadedFile);

        // Set up database transaction
        connection.setAutoCommit(false);

        // WARNING: This deletes all existing data.
        Statement stmtDelete = connection.createStatement();
        stmtDelete.executeUpdate("DELETE FROM datasets");

        // UPDATED: Use HSSFWorkbook for old .xls files
        POIFSFileSystem fs = new POIFSFileSystem(input);
        HSSFWorkbook wb = new HSSFWorkbook(fs);
        Sheet sheet = wb.getSheetAt(0);
        Row row;

        String sql = "INSERT INTO datasets(urlid, URL, Source_IP, Source_Port, Destination_IP, Destination_Port, Timestamp, Attack_Type, hcode, Gov_Classify_Type, hcode1) VALUES (?,?,?,?,?,?,?,?,?,?,?)";
        PreparedStatement pstmt = connection.prepareStatement(sql);

        // Loop through rows (skip header row i=0)
        for (int i = 1; i <= sheet.getLastRowNum(); i++) {
            row = sheet.getRow(i);
            if (row == null) continue;

            String urlid = (row.getCell(0) != null) ? row.getCell(0).toString() : "";
            String URL = (row.getCell(1) != null) ? row.getCell(1).toString() : "";
            String sourceIP = (row.getCell(2) != null) ? row.getCell(2).toString() : "";
            String sourcePort = (row.getCell(3) != null) ? row.getCell(3).toString().replace(".0", "") : "";
            String destIP = (row.getCell(4) != null) ? row.getCell(4).toString() : "";
            String destPort = (row.getCell(5) != null) ? row.getCell(5).toString().replace(".0", "") : "";
            String timestamp = (row.getCell(6) != null) ? row.getCell(6).toString() : "";
            String attackType = (row.getCell(7) != null) ? row.getCell(7).toString() : "";
            String govClassifyType = (row.getCell(8) != null) ? row.getCell(8).toString() : "";

            // Securely hash data
            String hcode = getHash(attackType);
            String hcode1 = getHash(govClassifyType);

            // Set parameters
            pstmt.setString(1, urlid);
            pstmt.setString(2, URL);
            pstmt.setString(3, sourceIP);
            pstmt.setString(4, sourcePort);
            pstmt.setString(5, destIP);
            pstmt.setString(6, destPort);
            pstmt.setString(7, timestamp);
            pstmt.setString(8, attackType);
            pstmt.setString(9, hcode);
            pstmt.setString(10, govClassifyType);
            pstmt.setString(11, hcode1);
            
            pstmt.addBatch();
            insertedRowCount++;
        }
        
        pstmt.executeBatch();
        connection.commit();
        
        statusMessage = insertedRowCount + " records were successfully imported.";
        statusType = "success";
        
        input.close();
        wb.close();
        uploadedFile.delete();

    } catch (Exception e) {
        if (connection != null) try { connection.rollback(); } catch (SQLException ex) {}
        statusMessage = "Upload Failed: " + e.getMessage();
    } finally {
        if (connection != null) try { connection.close(); } catch (SQLException ex) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dataset Upload Status</title>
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
        .status-card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .status-icon { font-size: 4rem; }
        .footer { background-color: #222529; color: #ccc; padding: 50px 0; margin-top: auto; }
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
        <div class="row justify-content-center w-100">
            <div class="col-md-8 col-lg-6">
                <div class="card status-card">
                    <div class="card-body text-center p-4 p-md-5">
                        <% if ("success".equals(statusType)) { %>
                            <div class="status-icon text-success mb-3"><i class="bi bi-check-circle-fill"></i></div>
                            <h2 class="card-title">Upload Successful</h2>
                        <% } else { %>
                            <div class="status-icon text-danger mb-3"><i class="bi bi-x-circle-fill"></i></div>
                            <h2 class="card-title">Upload Failed</h2>
                        <% } %>
                        <p class="lead text-muted"><%= statusMessage %></p>
                        <div class="d-grid gap-2 mt-4">
                            <a href="U_Upload_Datasets.jsp" class="btn btn-primary">Upload Another File</a>
                            <a href="U_Main.jsp" class="btn btn-outline-secondary">Back to Dashboard</a>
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
</body>
</html>