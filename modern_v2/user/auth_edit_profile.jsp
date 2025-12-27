<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <% String uname=(String) session.getAttribute("uname"); if(uname==null) { response.sendRedirect("login.jsp");
            return; } String email=request.getParameter("email"); String mobile=request.getParameter("mobile"); String
            address=request.getParameter("address"); String dob=request.getParameter("dob"); String
            gender=request.getParameter("gender"); try { if(connection !=null) { String
            query="update user set email=?, mobile=?, address=?, dob=?, gender=? where username=?" ; PreparedStatement
            ps=connection.prepareStatement(query); ps.setString(1, email); ps.setString(2, mobile); ps.setString(3,
            address); ps.setString(4, dob); ps.setString(5, gender); ps.setString(6, uname); int i=ps.executeUpdate();
            if(i> 0) {
            response.sendRedirect("profile.jsp?msg=update_success");
            } else {
            response.sendRedirect("edit_profile.jsp?msg=failed");
            }
            } else {
            out.println("DB Connection Failed");
            }
            } catch(Exception e) {
            out.println("Error: " + e.getMessage());
            }
            %>