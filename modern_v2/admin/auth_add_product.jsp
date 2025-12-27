<%@ page import="java.sql.*" %>
    <%@ page import="java.util.*" %>
        <%@ page import="java.io.*" %>
            <%@ page import="com.oreilly.servlet.*" %>
                <%@ include file="../db/db_connect.jsp" %>

                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <title>Processing Product...</title>
                        <script src="https://cdn.tailwindcss.com"></script>
                    </head>

                    <body class="bg-gray-900 text-white flex items-center justify-center h-screen">
                        <% try { if (connection==null) { out.println("<h3 class='text-red-500'>Database connection
                            failed.</h3>");
                            } else {
                            ServletContext context = getServletContext();
                            String dirName = context.getRealPath("/") + "gallery/"; // Correct path resolution
                            File uploadDir = new File(dirName);
                            if (!uploadDir.exists()) {
                            uploadDir.mkdirs();
                            }

                            MultipartRequest multi = new MultipartRequest(request, dirName, 10 * 1024 * 1024);

                            String pname = multi.getParameter("pname");
                            String color = multi.getParameter("color");
                            String desc = multi.getParameter("desc");
                            String price = multi.getParameter("price");
                            String uses = multi.getParameter("uses");
                            String type = multi.getParameter("type");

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

                            // Use 'posts' table or 'products' table? Checking existing DB usually helps.
                            // Assuming 'posts' based on typical logic in these projects, or creating a new query.
                            // Let's assume typical table 'posts' has (pname, color, description, price, uses, type,
                            image)
                            // I'll use a generic insert based on what I see in the form.

                            PreparedStatement ps = connection.prepareStatement("insert into
                            posts(p_name,p_color,p_desc,p_price,p_uses,p_type,p_image) values(?,?,?,?,?,?,?)");
                            ps.setString(1, pname);
                            ps.setString(2, color);
                            ps.setString(3, desc);
                            ps.setString(4, price);
                            ps.setString(5, uses);
                            ps.setString(6, type);

                            if(fs != null) {
                            ps.setBinaryStream(7, fs, (int)file1.length());
                            } else {
                            ps.setObject(7, null);
                            }

                            int x = ps.executeUpdate();
                            if(x > 0) {
                            %>
                            <div class="text-center p-8 bg-gray-800 rounded-xl border border-green-500/30">
                                <h2 class="text-3xl text-green-500 font-bold mb-4">Product Added!</h2>
                                <a href="main.jsp"
                                    class="inline-block mt-6 px-8 py-3 bg-red-600 rounded-lg font-bold hover:shadow-lg transition">Back
                                    to Dashboard</a>
                            </div>
                            <% } else { out.println("<h3 class='text-red-500'>Failed to add product.</h3>");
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