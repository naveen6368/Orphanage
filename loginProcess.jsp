<%@ page import="java.sql.*" %>
<%
    String u = request.getParameter("username");
    String p = request.getParameter("password");
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        PreparedStatement ps = con.prepareStatement("SELECT role FROM users WHERE username=? AND password=?");
        ps.setString(1, u); ps.setString(2, p);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            session.setAttribute("user", u);
            if (rs.getString("role").equals("admin")) {
                response.sendRedirect("admin/admin_dashboard.jsp");
            } else {
                response.sendRedirect("user_home.jsp");
            }
        } else {
            out.println("<script>alert('Wrong Credentials'); window.location='index.jsp';</script>");
        }
    } catch (Exception e) { out.print(e); }
%>