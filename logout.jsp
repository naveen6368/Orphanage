<%
    session.removeAttribute("user");
    session.invalidate(); // Destroys the session entirely
    response.sendRedirect("index.jsp");
%>