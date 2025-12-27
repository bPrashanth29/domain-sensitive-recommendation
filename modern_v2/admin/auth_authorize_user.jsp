<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <% String name=request.getParameter("name"); try { Statement st=connection.createStatement(); int
            i=st.executeUpdate("update user set status='Authorized' where username='" + name + "'");
        response.sendRedirect(" users.jsp"); } catch(Exception e) { out.println(e); } %>