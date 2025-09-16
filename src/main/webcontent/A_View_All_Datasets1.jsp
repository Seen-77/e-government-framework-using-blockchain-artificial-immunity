<%-- 
    This file contains the redesigned data table to be included in the main page.
    It is NOT a full HTML page by itself.
--%>
<%@ include file="connect.jsp" %>
<%@ page import="java.sql.*" %>

<div class="card">
    <div class="card-header">
        <h4 class="card-title mb-0">Complete Dataset Records</h4>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-striped table-hover table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>URL ID</th>
                        <th>URL</th>
                        <th>Source IP</th>
                        <th>Source Port</th>
                        <th>Dest. IP</th>
                        <th>Dest. Port</th>
                        <th>Timestamp</th>
                        <th>Attack Type</th>
                        <th>Hash Code</th>
                        <th>Gov. Classify</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        String s1, s2, s3, s4, s5, s6, s7, s8, s9, s10;
                        int i = 0;
                        try 
                        {
                            String query = "select * from datasets"; 
                            Statement st = connection.createStatement();
                            ResultSet rs = st.executeQuery(query);

                            if (!rs.isBeforeFirst()) {
                                out.println("<tr><td colspan='10' class='text-center'>No datasets found.</td></tr>");
                            }

                            while (rs.next())
                            {
                                i = rs.getInt(1);
                                s1 = rs.getString(2);    // URL
                                s2 = rs.getString(3);    // Source_IP
                                s3 = rs.getString(4);    // Source_Port
                                s4 = rs.getString(5);    // Destination_IP
                                s5 = rs.getString(6);    // Destination_Port
                                s6 = rs.getString(7);    // Timestamp
                                s7 = rs.getString(8);    // Attack_Type
                                s8 = rs.getString(9);    // Hash Code (from Attack_Type)
                                s10 = rs.getString(11);  // Gov_Classify_Type
                    %>
                    <tr>
                        <td><%= i %></td>
                        <td style="word-wrap: break-word; max-width: 250px;"><%= s1 %></td>
                        <td><%= s2 %></td>
                        <td><%= s3 %></td>
                        <td><%= s4 %></td>
                        <td><%= s5 %></td>
                        <td><%= s6 %></td>
                        <td><%= s7 %></td>
                        <td style="font-family: monospace; font-size: 0.8em;"><%= s8 %></td>
                        <td><%= s10 %></td>
                    </tr>
                    <%
                            }
                            connection.close();
                        }
                        catch(Exception e)
                        {
                            out.println("<tr><td colspan='10' class='text-center text-danger'>An error occurred: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>