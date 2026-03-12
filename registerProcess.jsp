<%@ page import="java.sql.*" %>
<%
    String u = request.getParameter("username");
    String p = request.getParameter("password");
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password, role) VALUES (?, ?, 'user')");
        ps.setString(1, u); ps.setString(2, p);
        ps.executeUpdate();
        out.println("<script>alert('Account Created!'); window.location='index.jsp';</script>");
    } catch (Exception e) { out.print("Error: " + e); }
%>