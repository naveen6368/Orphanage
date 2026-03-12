<%@ page import="java.sql.*" %>
<%
    // Get parameters from the form
    String name = request.getParameter("name");
    String age = request.getParameter("age");
    String gender = request.getParameter("gender");
    String admissionDate = request.getParameter("admission_date");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
        
        // Prepare SQL to prevent SQL Injection
        String query = "INSERT INTO children (name, age, gender, admission_date, status) VALUES (?, ?, ?, ?, 'Available')";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setInt(2, Integer.parseInt(age));
        ps.setString(3, gender);
        ps.setString(4, admissionDate);
        
        int i = ps.executeUpdate();
        if(i > 0) {
            out.println("<script>alert('Child Record Added Successfully'); window.location='index.jsp';</script>");
        }
        con.close();
    } catch(Exception e) {
        out.print("Error: " + e.getMessage());
    }
%>