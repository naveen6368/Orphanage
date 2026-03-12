<%@ page import="java.sql.*" %>
<% if(session.getAttribute("user") == null) response.sendRedirect("../index.jsp"); %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Adoptions</title>
    <style>
        body { font-family: sans-serif; padding: 20px; background: #f4f7f6; }
        table { width: 100%; border-collapse: collapse; background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background: #2c3e50; color: white; }
        .btn-approve { background: #28a745; color: white; padding: 5px 10px; text-decoration: none; border-radius: 4px; font-weight: bold; }
        .status-success { color: #28a745; font-weight: bold; }
    </style>
</head>
<body>
    <h2>Adoption Requests Management</h2>
    <table>
        <tr>
            <th>Applicant</th>
            <th>Contact</th>
            <th>Child ID</th>
            <th>Current Status</th>
            <th>Action</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                // Join with children table to show the child's name if you prefer
                String sql = "SELECT * FROM adoption";
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(sql);
                while(rs.next()) {
                    int appId = rs.getInt("id");
                    String status = rs.getString("status");
        %>
        <tr>
    <td><%= rs.getString("applicant_name") %></td>
    <td><%= rs.getString("contact") %></td>
    <td><%= rs.getInt("child_id") %></td>
    <td><%= status %></td>
    <td>
        <% if(status.equalsIgnoreCase("Pending")) { %>
            <a href="updateAdoption.jsp?id=<%= appId %>&status=Approved" class="btn-approve">Approve</a>
            <a href="updateAdoption.jsp?id=<%= appId %>&status=Rejected" 
               style="background:#dc3545; color:white; padding:5px 10px; text-decoration:none; border-radius:4px; margin-left:5px;"
               onclick="return confirm('Are you sure you want to reject this request?')">Reject</a>
        <% } else { %>
            <span class="status-<%= status %>"><%= status %></span>
        <% } %>
    </td>
</tr>
        <%
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        %>
    </table>
</body>
</html>