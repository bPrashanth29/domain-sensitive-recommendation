<%@ page import="java.sql.*" %>
<%@ include file="db/db_connect.jsp" %>
<%
    try {
        if(connection != null) {
            Statement st = connection.createStatement();
            // Create req_response table if it doesn't exist
            String createTable = "CREATE TABLE IF NOT EXISTS req_response ("
                + "id INT AUTO_INCREMENT PRIMARY KEY, "
                + "request_from VARCHAR(100), "
                + "request_to VARCHAR(100), "
                + "status VARCHAR(50), "
                + "dt TIMESTAMP DEFAULT CURRENT_TIMESTAMP)";
            st.executeUpdate(createTable);
            out.println("Social Tables Initialized Successfully!");
        } else {
            out.println("DB Connection Failed");
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
