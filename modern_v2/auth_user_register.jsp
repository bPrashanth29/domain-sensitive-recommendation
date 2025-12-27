<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>
<%@ page import="com.oreilly.servlet.*" %>
<%@ include file="db/db_connect.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Processing Registration...</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 text-white flex items-center justify-center h-screen">
<%
try {
    if (connection == null) {
        out.println("<h3 class='text-red-500'>Database connection failed.</h3>");
    } else {
        ServletContext context = getServletContext();
        String dirName = context.getRealPath("/modern_v2/gallery/");
        
        File uploadDir = new File(dirName);
        if(!uploadDir.exists()) {
             uploadDir.mkdirs();
        }

        MultipartRequest multi = new MultipartRequest(request, dirName, 10 * 1024 * 1024);
        
        String uname = multi.getParameter("userid");
        String pass = multi.getParameter("pass");
        String email = multi.getParameter("email");
        String mobile = multi.getParameter("mobile");
        String address = multi.getParameter("address");
        String dob = multi.getParameter("dob");
        String gender = multi.getParameter("gender");
        
        Enumeration files = multi.getFileNames();
        String image = "";
        File file1 = null;
        FileInputStream fs = null;
        
        while (files.hasMoreElements()) {
             String paramname = (String) files.nextElement();
             if(paramname != null){
                 image = multi.getFilesystemName(paramname);
                 if(image != null) {
                    file1 = new File(dirName + File.separator + image);
                    fs = new FileInputStream(file1);
                 }
             }
        }
        
        Statement st = connection.createStatement();
        ResultSet rs = st.executeQuery("select * from user where username='" + uname + "'");
        
        if (rs.next()) {
             %>
             <div class="text-center p-8 bg-gray-800 rounded-xl">
                <h2 class="text-2xl text-yellow-500 mb-4">Username Already Exists</h2>
                <p>Please choose a different username.</p>
                <a href="user/register.jsp" class="inline-block mt-4 px-6 py-2 bg-gray-700 rounded hover:bg-gray-600 transition">Try Again</a>
             </div>
             <%
        } else {
            PreparedStatement ps = connection.prepareStatement("insert into user(username,password,email,mobile,address,dob,gender,status,image) values(?,?,?,?,?,?,?,?,?)");
            ps.setString(1, uname);
            ps.setString(2, pass);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, address);
            ps.setString(6, dob);
            ps.setString(7, gender);
            ps.setString(8, "Waiting"); 
            
            if(fs != null) {
                 ps.setBinaryStream(9, fs, (int)file1.length());
            } else {
                 ps.setObject(9, null);
            }
            
            int x = ps.executeUpdate();
            if(x > 0) {
                %>
                <div class="text-center p-8 bg-gray-800 rounded-xl border border-green-500/30">
                    <h2 class="text-3xl text-green-500 font-bold mb-4">Registration Successful!</h2>
                    <p class="text-gray-300">Your account has been created.</p>
                    <a href="user/login.jsp" class="inline-block mt-6 px-8 py-3 bg-gradient-to-r from-green-600 to-teal-600 rounded-lg font-bold hover:shadow-lg transition">Login Now</a>
                </div>
                <%
            } else {
                out.println("<h3 class='text-red-500'>Registration Failed (SQL Error).</h3>");
            }
        }
    }
} catch (Exception e) {
    out.println("<div class='p-8 bg-red-900/20 text-red-500 rounded-xl'>");
    out.println("<h3 class='font-bold text-xl mb-2'>Error Occurred</h3>");
    out.println("<p>" + e.getMessage() + "</p>");
    e.printStackTrace(new java.io.PrintWriter(out));
    out.println("</div>");
}
%>
</body>
</html>
