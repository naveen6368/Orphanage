<%@ page import="java.sql.*" %>
<% if(session.getAttribute("user") == null) response.sendRedirect("../index.jsp"); %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
    <style>
        body { font-family: sans-serif; margin: 0; display: flex; background: #f4f7f6; }
        .sidebar { width: 250px; background: #2c3e50; height: 100vh; color: white; padding: 20px; }
        .sidebar a { display: block; color: white; padding: 10px; text-decoration: none; margin-bottom: 5px; background: #34495e; border-radius: 4px; }
        .main { flex-grow: 1; padding: 30px; }
        .stat-card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: inline-block; min-width: 200px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; background: white; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background: #2c3e50; color: white; }
        .event-link { display: inline-block; margin-top: 20px; padding: 10px 15px; background: #e67e22; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h3>Admin Panel</h3>
        <p>Welcome, <%= session.getAttribute("user") %></p>
        <hr>
        <a href="../adoption/index.jsp">Manage Adoption</a>
        <a href="../children/index.jsp">Children Records</a>
        <a href="../donation/index.jsp">Donations</a>
        <a href="manage_events.jsp"> Post Events</a>
        <a href="manage_adoption.jsp"> Manage Adoptions</a>
        <a href="view_feedback.jsp">User Feedback</a>
        <a href="../logout.jsp" style="background: #e74c3c;">Logout</a>
    </div>

    <div class="main">
        <h1>Dashboard Overview</h1>
        
        <%
            int count = 0;
            Connection con = null;
            Statement st = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                
                // 1. Count Users
                st = con.createStatement();
                rs = st.executeQuery("SELECT COUNT(*) FROM users WHERE role='user'");
                if(rs.next()) count = rs.getInt(1);
        %>

        <div class="stat-card">
            <h3>Registered Users</h3>
            <h2 style="color: #2980b9;"><%= count %></h2>
        </div>

        <h3>User List</h3>
        <table>
            <tr><th>ID</th><th>Username</th><th>Role</th></tr>
            <%
                // 2. Fetch all users
                rs = st.executeQuery("SELECT * FROM users");
                while(rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("username") %></td>
                    <td><%= rs.getString("role") %></td>
                </tr>
            <%
                }
            } catch(Exception e) { 
                out.print("<p style='color:red;'>Error: " + e.getMessage() + "</p>"); 
            } finally {
                // Good practice to close resources
                if(rs != null) rs.close();
                if(st != null) st.close();
                if(con != null) con.close();
            }
            %>
        </table>

        <a href="manage_events.jsp" class="event-link"> Create New Event</a>
    </div>
</body>
</html>