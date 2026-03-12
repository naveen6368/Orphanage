<%@ page import="java.sql.*" %>

<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String message=request.getParameter("message");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db","root","");

PreparedStatement ps=con.prepareStatement("INSERT INTO feedback(name,email,message) VALUES(?,?,?)");
ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,message);
int i=ps.executeUpdate();
if(i>0){
response.sendRedirect("user_home.jsp");
}
con.close();
}catch(Exception e){
out.println(e);
}
%>