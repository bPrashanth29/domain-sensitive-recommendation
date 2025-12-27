<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <% String uname=(String) session.getAttribute("uname"); if(uname==null) { response.sendRedirect("login.jsp");
            return; } String oldpass=request.getParameter("oldpass"); String newpass=request.getParameter("newpass");
            String confpass=request.getParameter("confpass"); if(!newpass.equals(confpass)) {
            response.sendRedirect("change_password.jsp?msg=mismatch"); return; } try { if(connection !=null) { Statement
            st=connection.createStatement(); ResultSet rs=st.executeQuery("select * from user where
            username='" + uname + "' and password='" + oldpass + "'");
            if(rs.next()) {
                st.executeUpdate(" update user set password='" + newpass + "' where username='" + uname + "'");
                response.sendRedirect(" profile.jsp?msg=pass_updated"); } else {
            response.sendRedirect("change_password.jsp?msg=wrong"); } } } catch(Exception e) { out.println(e); } %>