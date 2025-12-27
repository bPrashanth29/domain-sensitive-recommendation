<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Recommend Product | DsRec V2</title>
            <script src="https://cdn.tailwindcss.com"></script>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                rel="stylesheet">
            <style>
                body {
                    font-family: 'Outfit', sans-serif;
                    background: #000;
                }

                .glass-panel {
                    background: rgba(10, 10, 10, 0.8);
                    backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.08);
                }
            </style>
        </head>

        <body class="min-h-screen text-white bg-black flex items-center justify-center relative">

            <% String uname=(String) session.getAttribute("uname"); if(uname==null) {
                response.sendRedirect("../user/login.jsp"); return; } String pid=request.getParameter("pid"); String
                pname=request.getParameter("pname"); %>

                <div class="glass-panel w-full max-w-md p-8 rounded-2xl relative z-10 mx-4">
                    <h2 class="text-2xl font-bold mb-2">Recommend <span class="text-pink-400">
                            <%= pname %>
                        </span></h2>
                    <p class="text-gray-400 text-sm mb-6">Select a friend to share this with.</p>

                    <form action="auth_recommend.jsp" method="post" class="space-y-4">
                        <input type="hidden" name="pid" value="<%= pid %>">

                        <div class="space-y-2 max-h-60 overflow-y-auto pr-2 custom-scrollbar">
                            <% try { if(connection !=null) { Statement st=connection.createStatement(); String
                                query="select * from req_response where (request_from='" + uname + "' or request_to='" +
                                uname + "') and status='Authorized'" ; ResultSet rs=st.executeQuery(query); boolean
                                hasFriends=false; while(rs.next()) { hasFriends=true; String
                                rFrom=rs.getString("request_from"); String rTo=rs.getString("request_to"); String
                                friendName=rFrom.equals(uname) ? rTo : rFrom; %>
                                <label
                                    class="flex items-center space-x-3 p-3 rounded-lg hover:bg-white/5 cursor-pointer border border-transparent hover:border-pink-500/20 transition">
                                    <input type="radio" name="friend" value="<%= friendName %>"
                                        class="accent-pink-500 w-5 h-5 bg-transparent" required>
                                    <img src="https://ui-avatars.com/api/?name=<%= friendName %>&background=000&color=fff"
                                        class="w-8 h-8 rounded-full">
                                    <span class="font-bold">
                                        <%= friendName %>
                                    </span>
                                </label>
                                <% } if(!hasFriends) { %>
                                    <div class='text-gray-500 text-sm text-center py-4'>
                                        You have no connected friends yet.
                                    </div>
                                    <% } } } catch(Exception e) { out.println(e); } %>
                        </div>

                        <div class="flex gap-4 pt-4 border-t border-white/10 mt-4">
                            <button type="submit"
                                class="flex-1 bg-pink-600 hover:bg-pink-500 py-3 rounded-xl font-bold transition">Send</button>
                            <a href="product_details.jsp?id=<%= pid %>"
                                class="flex-1 text-center bg-white/5 hover:bg-white/10 py-3 rounded-xl font-bold transition border border-white/10">Cancel</a>
                        </div>
                    </form>
                </div>

        </body>

        </html>