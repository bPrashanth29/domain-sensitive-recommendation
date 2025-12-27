<%@ page import="java.sql.*" %>
<%
    Connection connection = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/domain", "root", "root");
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<div style='color:red; padding:10px; border:1px solid red;'>");
        out.println("<strong>Database Error!</strong> " + e.getMessage());
        out.println("</div>");
    }
%>
