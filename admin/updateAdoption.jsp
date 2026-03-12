<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String newStatus = request.getParameter("status");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        
        // 1. Update the adoption request status
        PreparedStatement ps = con.prepareStatement("UPDATE adoption SET status=? WHERE id=?");
        ps.setString(1, newStatus);
        ps.setInt(2, Integer.parseInt(id));
        ps.executeUpdate();

        // 2. (Optional) Update the child's status to 'Adopted' so they don't show up for others
        // First, we need to find which child this request was for
        PreparedStatement ps2 = con.prepareStatement("SELECT child_id FROM adoption WHERE id=?");
        ps2.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps2.executeQuery();
        if(rs.next() && newStatus.equals("Approved")) {
            int childId = rs.getInt("child_id");
            PreparedStatement ps3 = con.prepareStatement("UPDATE children SET status='Adopted' WHERE id=?");
            ps3.setInt(1, childId);
            ps3.executeUpdate();
        }

        con.close();
        response.sendRedirect("manage_adoption.jsp");
    } catch(Exception e) { out.print(e); }
%>