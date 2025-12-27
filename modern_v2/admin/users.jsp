<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Authorize Users | Admin</title>
            <script src="https://cdn.tailwindcss.com"></script>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
            <style>
                body {
                    font-family: 'Inter', sans-serif;
                    background: #0f1115;
                }

                .glass {
                    background: rgba(255, 255, 255, 0.05);
                    backdrop-filter: blur(10px);
                }
            </style>
        </head>

        <body class="min-h-screen text-white bg-gradient-to-br from-black via-gray-900 to-gray-800 flex">

            <% String admin=(String) session.getAttribute("admin"); if(admin==null) {
                response.sendRedirect("../admin/login.jsp"); return; } %>

                <aside
                    class="w-64 min-h-screen fixed left-0 top-0 z-20 hidden md:block border-r border-red-500/10 bg-black/40 backdrop-blur-md">
                    <div class="p-6 border-b border-red-500/10">
                        <h2 class="text-2xl font-bold text-red-500 tracking-wider">DsRec <span
                                class="text-white text-base font-light">Admin</span></h2>
                    </div>
                    <nav class="p-4 space-y-2">
                        <a href="main.jsp"
                            class="block px-4 py-2 rounded text-gray-400 hover:text-white hover:bg-white/5 transition">Dashboard</a>
                        <a href="users.jsp"
                            class="block px-4 py-2 rounded bg-red-600/10 text-red-500 border border-red-500/20">Authorize
                            Users</a>
                        <a href="add_product.jsp"
                            class="block px-4 py-2 rounded text-gray-400 hover:text-white hover:bg-white/5 transition">Add
                            Products</a>
                    </nav>
                </aside>

                <main class="flex-1 md:ml-64 p-8">
                    <h1 class="text-3xl font-bold mb-8">User Management</h1>

                    <div class="glass border border-white/10 rounded-2xl overflow-hidden">
                        <table class="w-full text-left">
                            <thead class="bg-white/5 text-xs uppercase text-gray-400">
                                <tr>
                                    <th class="p-4">User</th>
                                    <th class="p-4">Email</th>
                                    <th class="p-4">Location</th>
                                    <th class="p-4">Status</th>
                                    <th class="p-4">Action</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-white/5 text-sm">
                                <% try { Statement st=connection.createStatement(); ResultSet rs=st.executeQuery("select
                                    * from user"); while(rs.next()) { String uid=rs.getString("id"); // Make sure ID
                                    exists String name=rs.getString("username"); String email=rs.getString("email");
                                    String addr=rs.getString("address"); String status=rs.getString("status"); String
                                    image=rs.getString("image"); %>
                                    <tr class="hover:bg-white/5 transition">
                                        <td class="p-4 flex items-center space-x-3">
                                            <img src="../gallery/<%= image %>"
                                                class="w-10 h-10 rounded-full object-cover border border-white/20"
                                                alt="">
                                            <span class="font-bold">
                                                <%= name %>
                                            </span>
                                        </td>
                                        <td class="p-4 text-gray-300">
                                            <%= email %>
                                        </td>
                                        <td class="p-4 text-gray-400">
                                            <%= addr %>
                                        </td>
                                        <td class="p-4">
                                            <% if("Authorized".equalsIgnoreCase(status)) { %>
                                                <span
                                                    class="px-2 py-1 bg-green-500/20 text-green-400 rounded text-xs border border-green-500/30">Authorized</span>
                                                <% } else { %>
                                                    <span
                                                        class="px-2 py-1 bg-yellow-500/20 text-yellow-400 rounded text-xs border border-yellow-500/30">Waiting</span>
                                                    <% } %>
                                        </td>
                                        <td class="p-4">
                                            <% if(!"Authorized".equalsIgnoreCase(status)) { %>
                                                <a href="auth_authorize_user.jsp?name=<%= name %>"
                                                    class="text-green-400 hover:text-green-300 font-bold text-xs uppercase tracking-wide border border-green-500/50 px-3 py-1 rounded hover:bg-green-500/10 transition">Approve</a>
                                                <% } else { %>
                                                    <a href="auth_delete_user.jsp?name=<%= name %>"
                                                        class="text-red-400 hover:text-red-300 font-bold text-xs uppercase tracking-wide border border-red-500/50 px-3 py-1 rounded hover:bg-red-500/10 transition">Delete</a>
                                                    <% } %>
                                        </td>
                                    </tr>
                                    <% } } catch(Exception e) { out.println(e); } %>
                            </tbody>
                        </table>
                    </div>
                </main>

        </body>

        </html>