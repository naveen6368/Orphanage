<%@ page import="java.sql.*" %>
<%
    String applicantName = request.getParameter("applicant_name");
    String childId = request.getParameter("child_id");
    String contact = request.getParameter("contact");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        
        String query = "INSERT INTO adoption (child_id, applicant_name, contact, status) VALUES (?, ?, ?, 'Pending')";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, Integer.parseInt(childId));
        ps.setString(2, applicantName);
        ps.setString(3, contact);
        
        ps.executeUpdate();
        out.println("<script>alert('Adoption Request Submitted Successfully'); window.location='../dashboard.jsp';</script>");
        con.close();
    } catch(Exception e) {
        out.print("Error: " + e.getMessage());
    }
%>