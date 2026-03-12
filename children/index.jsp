<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Children Records</title>
    <style>
        body { font-family: sans-serif; padding: 20px; background: #f8f9fa; }
        .form-box { background: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; background: white; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: left; }
        th { background: #007bff; color: white; }
        input, select { padding: 8px; margin: 5px; border-radius: 4px; border: 1px solid #ccc; }
    </style>
</head>
<body>
    <h2>Orphanage Children Records</h2>
    <div class="form-box">
        <form action="saveChild.jsp" method="post">
            <input type="text" name="name" placeholder="Child Name" required>
            <input type="number" name="age" placeholder="Age" required>
            <select name="gender">
                <option value="Male">Male</option>
                <option value="Female">Female</option>
            </select>
            <input type="date" name="admission_date" required>
            <button type="submit" style="background:#28a745; color:white; border:none; padding:8px 15px; border-radius:4px;">Add Child</button>
        </form>
    </div>

    <table>
        <tr><th>Name</th><th>Age</th><th>Gender</th><th>Admission Date</th></tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                ResultSet rs = con.createStatement().executeQuery("SELECT * FROM children");
                while(rs.next()){
                    out.print("<tr><td>"+rs.getString("name")+"</td><td>"+rs.getInt("age")+"</td><td>"+rs.getString("gender")+"</td><td>"+rs.getDate("admission_date")+"</td></tr>");
                }
                con.close();
            } catch(Exception e) { out.print(e); }
        %>
    </table>
</body>
</html>