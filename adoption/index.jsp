<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Adoption Requests</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        .status-pending { color: orange; font-weight: bold; }
        .status-Approved { color: green; font-weight: bold; }
        .status-Pending { color: orange; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; border: 1px solid #ccc; }
    </style>
</head>
<body>
    <h2>Adoption Management</h2>
    <table>
        <tr><th>Applicant</th><th>Contact</th><th>Child ID</th><th>Status</th></tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                ResultSet rs = con.createStatement().executeQuery("SELECT * FROM adoption");
                while(rs.next()){
                    out.print("<tr><td>"+rs.getString("applicant_name")+"</td><td>"+rs.getString("contact")+"</td><td>"+rs.getInt("child_id")+"</td><td class='status-pending'>"+rs.getString("status")+"</td></tr>");
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        %>
    </table>
</body>
</html>