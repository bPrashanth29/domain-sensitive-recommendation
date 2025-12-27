<%@ page import="java.sql.*" %>
<%@ include file="db/db_connect.jsp" %>
<%
    String uname = request.getParameter("userid");
    String pass = request.getParameter("pass");

    if(connection != null) {
        try {
            Statement st = connection.createStatement();
            ResultSet rs = st.executeQuery("select * from admin where name='" + uname + "' and pass='" + pass + "'");
            if(rs.next()) {
                session.setAttribute("admin", uname);
                response.sendRedirect("admin/main.jsp");
            } else {
                response.sendRedirect("admin/login.jsp?msg=failed");
            }
        } catch(Exception e) {
            out.println(e.getMessage());
        }
    } else {
        out.println("DB Connection failed");
    }
%>
