<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <% String id=request.getParameter("id"); try { if(connection !=null) { Statement
            st=connection.createStatement(); int i=st.executeUpdate("update req_response set status='Authorized' where
            id='" + id + "'");
            response.sendRedirect(" view_requests.jsp?msg=accepted"); } } catch(Exception e) { out.println(e); } %>