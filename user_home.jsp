
<% if(session.getAttribute("user") == null) response.sendRedirect("index.jsp"); %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Orphanage Connecting System</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial, Helvetica, sans-serif;
}

body{
background:#f4f6f9;
}

/* Header */
header{
display:flex;
justify-content:space-between;
align-items:center;
background:#2c3e50;
padding:15px 50px;
color:white;
}

.logo{
font-size:22px;
font-weight:bold;
}

nav a{
color:white;
text-decoration:none;
margin-left:20px;
font-size:16px;
transition:0.3s;
}

nav a:hover{
color:#f1c40f;
}

.Logout:hover{
    color:rgba(255, 0, 0, 0.5);
}

/* Hero Section */
.hero{
height:85vh;
display:flex;
flex-direction:column;
justify-content:center;
align-items:center;
text-align:center;
background:linear-gradient(rgba(0, 0, 0, 0.5), rgba(0,0,0,0.5)),
url('https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?auto=format&fit=crop&w=1350&q=80');
background-size:cover;
background-position:center;
color:white;
padding:20px;
}

.hero h1{
font-size:45px;
margin-bottom:20px;
}

.hero p{
font-size:18px;
width:60%;
margin-bottom:30px;
}

/* Buttons */
.buttons{
display:flex;
gap:20px;
}

.btn{
background:#27ae60;
color:white;
padding:12px 25px;
text-decoration:none;
border-radius:5px;
font-size:16px;
}

.btn:hover{
background:#1e8449;
}

.btn2{
background:#3498db;
color:white;
padding:12px 25px;
text-decoration:none;
border-radius:5px;
font-size:16px;
}

.btn2:hover{
background:#21618c;
}
/* Footer */
footer{
background:#2c3e50;
color:white;
text-align:center;
padding:15px;
}
</style>
</head>
<body>
<header>
<div class="logo">Orphanage Connecting System</div>
<nav>
<a href="About.html">About</a>
<a href="contact.html">Contact</a>
<a href="logout.jsp" class="Logout">Logout</a>

</nav>
</header>
<section class="hero">
<h1>Welcome to the Orphanage System, <%= session.getAttribute("user") %>!</h1>
<p>Thank you for registering as a user.</p>
<p>
Our Orphanage Connecting System helps families connect with orphanages
and provide better opportunities for children.
</p>
<div class="buttons">
    <a href="dashboard.jsp" class="btn">Adoption and Donation</a>
    <a href="feedback.html" class="btn2">Feedback</a>
</div>
</section>
<section style="padding:50px;background:white;">
<h2 style="text-align:center;margin-bottom:30px;">Upcoming Events</h2>

<div style="width:80%;margin:auto;">

<table style="width:100%;border-collapse:collapse;">
<tr style="background:#2c3e50;color:white;">
<th style="padding:12px;">Event Title</th>
<th style="padding:12px;">Description</th>
<th style="padding:12px;">Date</th>
</tr>

<%
try{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db","root","");
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM events ORDER BY event_date ASC");
while(rs.next()){
%>
<tr style="border-bottom:1px solid #ddd;">
<td style="padding:12px;"><%= rs.getString("title") %></td>
<td style="padding:12px;"><%= rs.getString("description") %></td>
<td style="padding:12px;"><%= rs.getDate("event_date") %></td>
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
</section>
<footer>
<p>@ 2026 Orphanage Connecting System | All Rights Reserved</p>
</footer>
</body>
</html>