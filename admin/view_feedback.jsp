<%@ page import="java.sql.*" %>
<% if(session.getAttribute("user") == null) response.sendRedirect("../index.jsp"); %>

<!DOCTYPE html>
<html>
<head>
<title>User Feedback</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
padding:30px;
}

.container{
max-width:900px;
margin:auto;
}

h2{
text-align:center;
margin-bottom:20px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
}

th,td{
padding:12px;
border:1px solid #ddd;
text-align:left;
}

th{
background:#2c3e50;
color:white;
}

.back{
display:inline-block;
margin-bottom:15px;
text-decoration:none;
background:#3498db;
color:white;
padding:8px 15px;
border-radius:5px;
}

</style>
</head>

<body>

<div class="container">

<a href="admin_dashboard.jsp" class="back"> Back to Dashboard</a>

<h2>User Feedback</h2>

<table>

<tr>
<th>Name</th>
<th>Email</th>
<th>Message</th>
<th>Date</th>
</tr>

<%
try{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db","root","");
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM feedback ORDER BY date DESC");
while(rs.next()){
%>
<tr>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("message") %></td>
<td><%= rs.getTimestamp("date") %></td>
</tr>
<%
}
con.close();
}catch(Exception e){
out.println(e);
}
%>
</table>
</div>
</body>
</html>