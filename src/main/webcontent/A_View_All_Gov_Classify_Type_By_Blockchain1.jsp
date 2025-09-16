<%-- 
    This file contains the redesigned content to be included in the main page.
    It is NOT a full HTML page by itself.
--%>
<%@ include file="connect.jsp" %>
<%@ page import="java.io.*, java.util.*, java.sql.*" %>

<div class="accordion" id="govClassifyAccordion">
    <%
        String s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, hsign, s111;
        int i = 0;
        int blockCounter = 0; // Counter for unique accordion IDs

        try {
            // Note: Using hcode1 as per your original file
            String str1 = "select distinct(hcode1) from datasets";
            Statement st1 = connection.createStatement();
            ResultSet rs1 = st1.executeQuery(str1);

            if (!rs1.isBeforeFirst()) {
                out.println("<div class='alert alert-info'>No Government Classification data found in the blockchain.</div>");
            }

            while (rs1.next()) {
                hsign = rs1.getString(1);
                blockCounter++;
    %>
    <div class="accordion-item">
        <h2 class="accordion-header" id="heading<%= blockCounter %>">
            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse<%= blockCounter %>" aria-expanded="false" aria-controls="collapse<%= blockCounter %>">
                <i class="bi bi-tags-fill me-2"></i> Block Details <span class="hash-code">(Hash: <%= hsign %>)</span>
            </button>
        </h2>
        <div id="collapse<%= blockCounter %>" class="accordion-collapse collapse" aria-labelledby="heading<%= blockCounter %>" data-bs-parent="#govClassifyAccordion">
            <div class="accordion-body">
                <%
                    // Note: Using hcode1 in the where clause
                    String query = "select * from datasets where hcode1 = '" + hsign + "' ";
                    Statement st = connection.createStatement();
                    ResultSet rs = st.executeQuery(query);
                    String classifyType = "N/A";
                    if(rs.next()) { // Move to the first row to get the classify type
                        classifyType = rs.getString(11);
                        rs.beforeFirst(); // Reset the cursor to the beginning
                    }
                %>
                <h5 class="mb-3">Gov Classify Type: <span class="text-primary"><%= classifyType %></span></h5>
                <div class="table-responsive">
                    <table class="table table-sm table-striped table-bordered">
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
                                <th>Gov. Classify</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                while (rs.next()) {
                                    i = rs.getInt(1);
                                    s1 = rs.getString(2);    // URL
                                    s2 = rs.getString(3);    // Source_IP
                                    s3 = rs.getString(4);    // Source_Port
                                    s4 = rs.getString(5);    // Destination_IP
                                    s5 = rs.getString(6);    // Destination_Port
                                    s6 = rs.getString(7);    // Timestamp
                                    s7 = rs.getString(8);    // Attack_Type
                                    s10 = rs.getString(11);  // Gov_Classify_Type
                            %>
                            <tr>
                                <td><%= i %></td>
                                <td class="url-cell"><%= s1 %></td>
                                <td><%= s2 %></td>
                                <td><%= s3 %></td>
                                <td><%= s4 %></td>
                                <td><%= s5 %></td>
                                <td><%= s6 %></td>
                                <td><%= s7 %></td>
                                <td><%= s10 %></td>
                            </tr>
                            <%
                                } // End of inner while loop
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <%
            } // End of outer while loop
            connection.close();
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>An error occurred: " + e.getMessage() + "</div>");
        }
    %>
</div>