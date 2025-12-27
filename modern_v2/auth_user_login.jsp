<%@ page import="java.sql.*" %>
<%@ include file="db/db_connect.jsp" %>
<%
    String uname = request.getParameter("userid");
    String pass = request.getParameter("pass");

    if(connection != null) {
        try {
            Statement st = connection.createStatement();
            ResultSet rs = st.executeQuery("select * from user where username='" + uname + "' and password='" + pass + "'");
            if(rs.next()) {
                session.setAttribute("uname", uname);
                session.setAttribute("email", rs.getString("email"));
                response.sendRedirect("user/main.jsp");
            } else {
                response.sendRedirect("user/login.jsp?msg=failed");
            }
        } catch(Exception e) {
            out.println(e.getMessage());
        }
    } else {
        out.println("DB Connection failed");
    }
%>
