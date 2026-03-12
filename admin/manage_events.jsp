<%@ page import="java.sql.*" %>
<% if(session.getAttribute("user") == null) response.sendRedirect("../index.jsp"); %>
<!DOCTYPE html>
<html>
<head>
    <title>Event Management</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f7f6; padding: 30px; }
        .container { max-width: 900px; margin: auto; }
        .form-card { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); margin-bottom: 30px; }
        input, textarea { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 5px; box-sizing: border-box; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; color: white; }
        .btn-add { background: #28a745; width: 100%; }
        .btn-edit { background: #ffc107; color: black; text-decoration: none; padding: 5px 10px; font-size: 13px; }
        .btn-del { background: #dc3545; color: white; text-decoration: none; padding: 5px 10px; font-size: 13px; }
        table { width: 100%; border-collapse: collapse; background: white; margin-top: 20px; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
        th { background: #2c3e50; color: white; }
    </style>
</head>
<body>
<div class="container">
    <a href="admin_dashboard.jsp" style="text-decoration:none;"> Back to Dashboard</a>
    
    <%
        // Logic for EDIT - Fetch existing data if 'editId' is present in URL
        String editId = request.getParameter("editId");
        String eTitle = "", eDesc = "", eDate = "", actionLabel = "Post Event", hiddenId = "";
        
        if(editId != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM events WHERE id=?");
                ps.setInt(1, Integer.parseInt(editId));
                ResultSet rs = ps.executeQuery();
                if(rs.next()) {
                    eTitle = rs.getString("title");
                    eDesc = rs.getString("description");
                    eDate = rs.getString("event_date");
                    actionLabel = "Update Event";
                    hiddenId = editId;
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        }
    %>

    <h2>Event Management</h2>
    <div class="form-card">
        <form action="processEvent.jsp" method="post">
            <input type="hidden" name="id" value="<%= hiddenId %>">
            <input type="text" name="title" placeholder="Event Title" value="<%= eTitle %>" required>
            <textarea name="description" placeholder="Event Description" rows="3" required><%= eDesc %></textarea>
            <input type="date" name="event_date" value="<%= eDate %>" required>
            <button type="submit" class="btn btn-add"><%= actionLabel %></button>
        </form>
    </div>

    <h3>Active Events</h3>
    <table>
        <tr>
            <th>Title</th>
            <th>Date</th>
            <th>Actions</th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM events ORDER BY event_date ASC");
                while(rs.next()) {
                    int id = rs.getInt("id");
        %>
        <tr>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getDate("event_date") %></td>
            <td>
                <a href="manage_events.jsp?editId=<%= id %>" class="btn-edit">Edit</a>
                <a href="processEvent.jsp?delId=<%= id %>" class="btn-del" onclick="return confirm('Delete this event?')">Delete</a>
            </td>
        </tr>
        <%
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        %>
    </table>
</div>
</body>
</html>