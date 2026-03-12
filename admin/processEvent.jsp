<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String title = request.getParameter("title");
    String desc = request.getParameter("description");
    String date = request.getParameter("event_date");
    String delId = request.getParameter("delId");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");

        if (delId != null) {
            // DELETE ACTION
            PreparedStatement ps = con.prepareStatement("DELETE FROM events WHERE id=?");
            ps.setInt(1, Integer.parseInt(delId));
            ps.executeUpdate();
        } else if (id != null && !id.isEmpty()) {
            // UPDATE ACTION
            PreparedStatement ps = con.prepareStatement("UPDATE events SET title=?, description=?, event_date=? WHERE id=?");
            ps.setString(1, title);
            ps.setString(2, desc);
            ps.setString(3, date);
            ps.setInt(4, Integer.parseInt(id));
            ps.executeUpdate();
        } else {
            // ADD ACTION
            PreparedStatement ps = con.prepareStatement("INSERT INTO events (title, description, event_date) VALUES (?, ?, ?)");
            ps.setString(1, title);
            ps.setString(2, desc);
            ps.setString(3, date);
            ps.executeUpdate();
        }
        con.close();
        response.sendRedirect("manage_events.jsp");
    } catch (Exception e) {
        out.print("Error: " + e.getMessage());
    }
%>