<%@ page import="java.sql.*" %>
<%
    String donor = request.getParameter("donor_name");
    String amount = request.getParameter("amount");
    String purpose = request.getParameter("purpose");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        PreparedStatement ps = con.prepareStatement("INSERT INTO donations (donor_name, amount, purpose) VALUES (?, ?, ?)");
        ps.setString(1, donor);
        ps.setDouble(2, Double.parseDouble(amount));
        ps.setString(3, purpose);
        ps.executeUpdate();
        out.println("<script>alert('Thank you for your donation!'); window.location='../dashboard.jsp';</script>");
    } catch (Exception e) { out.print(e); }
%>