<%@ page import="java.sql.*" %>
<% if(session.getAttribute("user") == null) response.sendRedirect("index.jsp"); %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard | Orphanage System</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #96989b; margin: 0; padding: 20px; }
        .container { max-width: 1000px; margin: auto; }
        .card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        input, select, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; box-sizing: border-box; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; color: white; font-weight: bold; }
        .btn-donate { background: #28a745; }
        .btn-adopt { background: #007bff; }
        h2 { color: #333; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
    </style>
</head>
<body>
<div class="container">
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h1>Welcome, <%= session.getAttribute("user") %></h1>
        <a href="logout.jsp" style="color:red; text-decoration:none; font-weight:bold;">Logout</a>
    </div>

    <div class="card">
        <h2>Make a Donation</h2>
        <form action="donation/processDonation.jsp" method="post">
            <div class="form-group">
                <input type="hidden" name="donor_name" value="<%= session.getAttribute("user") %>">
                <input type="number" name="amount" placeholder="Enter Amount (₹)" required>
            </div>
            <div class="form-group">
                <input type="text" name="purpose" placeholder="Purpose (e.g., Food, Education, General Help)" required>
            </div>
            <button type="submit" class="btn btn-donate">Donate Now</button>
        </form>
    </div>

    <div class="card">
        <h2>Request for Adoption</h2>
        <form action="adoption/saveAdoption.jsp" method="post">
            <div class="form-group">
                <input type="hidden" name="applicant_name" value="<%= session.getAttribute("user") %>">
                <label>Select a Child:</label>
                <select name="child_id" required>
                    <option value="">-- Choose a Child --</option>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/orphanage_db", "root", "");
                            ResultSet rs = con.createStatement().executeQuery("SELECT id, name, age FROM children WHERE status='Available'");
                            while(rs.next()) {
                                out.print("<option value='"+rs.getInt("id")+"'>"+rs.getString("name")+" (Age: "+rs.getInt("age")+")</option>");
                            }
                            con.close();
                        } catch(Exception e) { out.print(e); }
                    %>
                </select>
            </div>
            <div class="form-group">
                <input type="text" name="contact" placeholder="Your Phone Number" required>
            </div>
            <button type="submit" class="btn btn-adopt">Submit Adoption Request</button>
        </form>
    </div>
</div>
</body>
</html>