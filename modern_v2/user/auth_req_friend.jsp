<%@ page import="java.sql.*" %>
<%@ include file="../db/db_connect.jsp" %>
<%
    String uname = (String) session.getAttribute("uname");
    String reqUser = request.getParameter("request"); 
    // The person I am requesting
    
    if(uname == null || reqUser == null || uname.equals(reqUser)) {
        response.sendRedirect("search_friends.jsp");
        return;
    }

    try {
        if(connection != null) {
            Statement st = connection.createStatement();
            // Check if request already exists (in either direction)
            String checkQuery = "select * from req_response where (request_from='" + uname + "' and request_to='" + reqUser + "') or (request_from='" + reqUser + "' and request_to='" + uname + "')";
            ResultSet rs = st.executeQuery(checkQuery);
            
            if(rs.next()) {
                // Request already exists
                response.sendRedirect("search_friends.jsp?msg=duplicate");
            } else {
                // Insert new request
                String query = "insert into req_response(request_from, request_to, status, dt) values(?,?,?,now())";
                PreparedStatement ps = connection.prepareStatement(query);
                ps.setString(1, uname);
                ps.setString(2, reqUser);
                ps.setString(3, "Waiting"); // Initial status
                
                int i = ps.executeUpdate();
                if(i > 0) {
                    response.sendRedirect("search_friends.jsp?msg=sent");
                } else {
                    response.sendRedirect("search_friends.jsp?msg=failed");
                }
            }
        }
    } catch(Exception e) {
        out.println(e);
    }
%>
