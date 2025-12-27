<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Find Friends | DsRec V2</title>
            <script src="https://cdn.tailwindcss.com"></script>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                rel="stylesheet">
            <style>
                body {
                    font-family: 'Outfit', sans-serif;
                    background: #000;
                    overflow: hidden;
                }

                .glass-panel {
                    background: rgba(10, 10, 10, 0.6);
                    backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.08);
                }

                .nav-item {
                    transition: all 0.3s;
                }

                .nav-item:hover {
                    background: rgba(236, 72, 153, 0.1);
                    transform: translateX(4px);
                }

                .nav-item.active {
                    background: linear-gradient(90deg, rgba(236, 72, 153, 0.2) 0%, transparent 100%);
                    border-left: 3px solid #ec4899;
                    color: #fff;
                }
            </style>
        </head>

        <body class="min-h-screen text-white bg-black flex overflow-hidden">
            <% String uname=(String) session.getAttribute("uname"); if(uname==null) {
                response.sendRedirect("login.jsp"); return; } String search=request.getParameter("search");
                if(search==null) search="" ; String msg=request.getParameter("msg"); %>
                <aside class="w-72 glass-panel min-h-screen fixed left-0 top-0 z-50 hidden md:flex flex-col border-r-0">
                    <div class="p-8 pb-4">
                        <h2 class="text-3xl font-bold tracking-tighter">
                            <span
                                class="text-transparent bg-clip-text bg-gradient-to-r from-pink-500 via-purple-500 to-cyan-500">DsRec</span>
                            <span class="text-xs align-top bg-white/10 px-1 rounded ml-1 text-gray-400">V2</span>
                        </h2>
                    </div>
                    <nav class="flex-1 px-4 space-y-1 mt-6 overflow-y-auto">
                        <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-4">Main
                            Menu</div>
                        <a href="main.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6">
                                </path>
                            </svg>
                            Overview
                        </a>
                        <a href="profile.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                            </svg>
                            My Profile
                        </a>
                        <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-8">
                            Connect</div>
                        <a href="search_friends.jsp"
                            class="nav-item active flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
                            </svg>
                            Find Friends
                        </a>
                        <a href="view_requests.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z">
                                </path>
                            </svg>
                            Friend Requests
                        </a>
                        <a href="my_friends.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z">
                                </path>
                            </svg>
                            My Connections
                        </a>
                        <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-8">
                            Explore</div>
                        <a href="products.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"></path>
                            </svg>
                            Browse Products
                        </a>
                        <a href="recommendations.jsp"
                            class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.54 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.784.57-1.838-.197-1.539-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z">
                                </path>
                            </svg>
                            For You
                        </a>
                    </nav>
                    <div class="p-6 mt-auto">
                        <a href="../index.jsp"
                            class="flex items-center justify-center space-x-2 w-full py-3 rounded-xl bg-red-500/10 border border-red-500/20 text-red-500 hover:bg-red-500 hover:text-white transition-all duration-300"><span
                                class="font-bold text-sm">Log Out</span></a>
                    </div>
                </aside>

                <main class="flex-1 md:ml-72 p-12 overflow-y-auto h-screen">
                    <header class="flex flex-col lg:flex-row justify-between lg:items-center gap-6 mb-12">
                        <div>
                            <h1
                                class="text-4xl font-bold text-transparent bg-clip-text bg-gradient-to-r from-pink-400 to-violet-400">
                                Discover Friends</h1>
                            <p class="text-gray-400 mt-2">Connect with users across the platform.</p>
                        </div>
                        <form class="flex" action="search_friends.jsp" method="get">
                            <input type="text" name="search" value="<%= search %>" placeholder="Find people..."
                                class="bg-gray-900 border border-gray-800 px-6 py-3 rounded-l-2xl focus:outline-none focus:border-pink-500 text-white w-64 lg:w-80 transition-all">
                            <button type="submit"
                                class="bg-gradient-to-r from-pink-600 to-violet-600 px-8 py-3 rounded-r-2xl hover:shadow-[0_0_20px_rgba(236,72,153,0.3)] transition-all font-bold">Search</button>
                        </form>
                    </header>

                    <% if(msg !=null) { String alertClass="bg-blue-500/10 border-blue-500/20 text-blue-400" ; String
                        msgText="" ; if("sent".equals(msg)) {
                        alertClass="bg-emerald-500/10 border-emerald-500/20 text-emerald-400" ;
                        msgText="Friend request sent successfully!" ; } else if("failed".equals(msg)) {
                        alertClass="bg-rose-500/10 border-rose-500/20 text-rose-400" ; msgText="Failed to send request."
                        ; } else if("duplicate".equals(msg)) {
                        alertClass="bg-amber-500/10 border-amber-500/20 text-amber-400" ;
                        msgText="Request already pending or you are already connected." ; } if(!msgText.isEmpty()) { %>
                        <div class="mb-8 p-5 border rounded-2xl text-center font-bold animate-enter <%= alertClass %>">
                            <%= msgText %>
                        </div>
                        <% } } %>

                            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8">
                                <% try { String query="select * from user where username!='" + uname
                                    + "' and status='Authorized'" ; if(search.length()> 0) query += " and username like
                                    '%" + search + "%'";

                                    if(connection != null) {
                                    Statement st = connection.createStatement();
                                    ResultSet rs = st.executeQuery(query);
                                    while(rs.next()) {
                                    String friendName = "";
                                    try { friendName = rs.getString("username"); } catch(Exception e) { friendName =
                                    rs.getString(2); }

                                    // FILTER: Skip suspected corrupted rows (non-printable chars or too long/short)
                                    if (friendName == null || friendName.length() < 2 ||
                                        !friendName.matches("^[a-zA-Z0-9_ -]+$")) { continue; } String city="" ; try {
                                        city=rs.getString("address"); } catch(Exception e) { city=rs.getString(6); }
                                        if(city==null) city="Private Location" ; // IMAGE HANDLING: Read BLOB and
                                        convert to Base64 String imageSrc="https://ui-avatars.com/api/?name=" +
                                        friendName.replace(" ", " +") + "&background=random" ; try { Blob
                                        imageBlob=rs.getBlob("image"); if (imageBlob !=null && imageBlob.length()> 0) {
                                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                                        String base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                                        imageSrc = "data:image/png;base64," + base64Image;
                                        }
                                        } catch (Exception e) {
                                        // Fallback if blob reading fails, keep the default avatar
                                        }

                                        String status = "None";
                                        Statement st2 = connection.createStatement();
                                        ResultSet rs2 = st2.executeQuery("select * from req_response where
                                        (request_from='" + uname + "' and request_to='" + friendName + "') or
                                        (request_from='" + friendName + "' and request_to='" + uname + "')");
                                        if(rs2.next()) {
                                        String dbStatus = rs2.getString("status");
                                        if("Authorized".equalsIgnoreCase(dbStatus)) status = "Connected";
                                        else if("Waiting".equalsIgnoreCase(dbStatus)) {
                                        if(rs2.getString("request_from").equals(uname)) status = "Pending";
                                        else status = "Received";
                                        }
                                        }
                                        %>
                                        <div
                                            class="glass-panel rounded-3xl p-8 text-center group hover:bg-white/5 transition-all duration-500 border border-white/5 hover:border-pink-500/30 relative overflow-hidden flex flex-col items-center">
                                            <div
                                                class="w-28 h-28 rounded-full p-1 bg-gradient-to-tr from-pink-500 via-purple-500 to-cyan-500 mb-6 shadow-2xl transition duration-500 group-hover:scale-105 shrink-0">
                                                <img src="<%= imageSrc %>"
                                                    class="w-full h-full object-cover rounded-full border-4 border-black"
                                                    alt="<%= friendName %>">
                                            </div>
                                            <h3 class="font-bold text-xl mb-1 text-white truncate w-full"
                                                title="<%= friendName %>">
                                                <%= friendName %>
                                            </h3>
                                            <p
                                                class="text-gray-500 text-[10px] mb-8 uppercase tracking-[0.2em] font-black truncate w-full">
                                                <%= city %>
                                            </p>
                                            <div class="w-full mt-auto">
                                                <% if("Connected".equals(status)) { %>
                                                    <div
                                                        class="w-full bg-emerald-500/10 text-emerald-400 py-3 rounded-2xl font-bold text-sm border border-emerald-500/20 shadow-[0_0_15px_rgba(16,185,129,0.1)]">
                                                        Connected</div>
                                                    <% } else if("Pending".equals(status)) { %>
                                                        <div
                                                            class="w-full bg-amber-500/10 text-amber-400 py-3 rounded-2xl font-bold text-sm border border-amber-500/20">
                                                            Request Sent</div>
                                                        <% } else if("Received".equals(status)) { %>
                                                            <a href="view_requests.jsp"
                                                                class="block w-full bg-cyan-600/20 hover:bg-cyan-600/30 text-cyan-400 py-3 rounded-2xl font-bold text-sm border border-cyan-500/20 transition-all">Respond
                                                                Now</a>
                                                            <% } else { %>
                                                                <a href="auth_req_friend.jsp?request=<%= friendName %>"
                                                                    class="block w-full bg-white/5 hover:bg-gradient-to-r hover:from-pink-600 hover:to-violet-600 py-3 rounded-2xl font-bold text-sm transition-all duration-300 hover:shadow-[0_0_20px_rgba(236,72,153,0.3)] border border-white/10 hover:border-transparent">Connect
                                                                    +</a>
                                                                <% } %>
                                            </div>
                                        </div>
                                        <% } } } catch(Exception e) { out.println("<div
                                            class='text-red-500 col-span-full text-center'>Error loading friends: " +
                                            e.getMessage() + "
                            </div>"); }
                            %>
                            </div>
                </main>
        </body>

        </html>