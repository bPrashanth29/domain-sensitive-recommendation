<%@ page import="java.sql.*" %>
<%@ include file="db/db_connect.jsp" %>
<%
    try {
        if(connection != null) {
            Statement st = connection.createStatement();
            // Create recommendations table if it doesn't exist
            String createTable = "CREATE TABLE IF NOT EXISTS recommendations ("
                + "id INT AUTO_INCREMENT PRIMARY KEY, "
                + "product_id INT, "
                + "user_from VARCHAR(100), "
                + "user_to VARCHAR(100), "
                + "dt TIMESTAMP DEFAULT CURRENT_TIMESTAMP)";
            st.executeUpdate(createTable);
            out.println("Recommendation Tables Initialized Successfully!");
        } else {
            out.println("DB Connection Failed");
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
