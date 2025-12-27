<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <% String uname=(String) session.getAttribute("uname"); if(uname==null) { response.sendRedirect("login.jsp");
            return; } String pid=request.getParameter("pid"); String friend=request.getParameter("friend"); try {
            if(connection !=null) { String
            query="insert into recommendations(product_id, user_from, user_to, dt) values(?,?,?,now())" ;
            PreparedStatement ps=connection.prepareStatement(query); ps.setString(1, pid); ps.setString(2, uname);
            ps.setString(3, friend); int i=ps.executeUpdate(); if(i> 0) {
            // Determine product name for clean redirect if possible, otherwise generic
            response.sendRedirect("products.jsp?msg=rec_sent");
            } else {
            response.sendRedirect("product_details.jsp?id=" + pid + "&msg=rec_failed");
            }
            }
            } catch(Exception e) {
            out.println(e);
            }
            %>