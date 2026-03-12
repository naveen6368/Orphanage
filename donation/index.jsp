<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donations</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        .card { background: #e9ecef; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; border: 1px solid #dee2e6; }
    </style>
</head>
<body>
    <h2>Donation History</h2>
    <table>
        <tr style="background:#343a40; color:white;">
            <th>Donor Name</th><th>Amount</th><th>Purpose</th><th>Date</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                ResultSet rs = con.createStatement().executeQuery("SELECT * FROM donations ORDER BY donation_date DESC");
                while(rs.next()){
                    out.print("<tr><td>"+rs.getString("donor_name")+"</td><td>₹"+rs.getBigDecimal("amount")+"</td><td>"+rs.getString("purpose")+"</td><td>"+rs.getTimestamp("donation_date")+"</td></tr>");
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        %>
    </table>
</body>
</html>