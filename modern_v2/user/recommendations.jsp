<%@ page import="java.sql.*" %>
<%@ include file="../db/db_connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Recommendations For You | DsRec</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background-color: #000; background-image: radial-gradient(circle at 50% 0%, rgba(236, 72, 153, 0.15) 0%, transparent 50%); color: white; overflow-hidden; }
        .glass-panel { background: rgba(10, 10, 10, 0.6); backdrop-filter: blur(20px); border: 1px solid rgba(255, 255, 255, 0.08); }
        .nav-item { transition: all 0.3s; }
        .nav-item:hover { background: rgba(236, 72, 153, 0.1); transform: translateX(4px); }
        .nav-item.active { background: linear-gradient(90deg, rgba(236, 72, 153, 0.2) 0%, transparent 100%); border-left: 3px solid #ec4899; color: #fff; }
    </style>
</head>
<body class="min-h-screen flex overflow-hidden">
    <% String uname = (String) session.getAttribute("uname"); if(uname == null) { response.sendRedirect("login.jsp"); return; } %>
    
    <aside class="w-72 glass-panel min-h-screen fixed left-0 top-0 z-50 hidden md:flex flex-col border-r-0">
        <div class="p-8 pb-4">
            <h2 class="text-3xl font-bold tracking-tighter">
                <span class="text-transparent bg-clip-text bg-gradient-to-r from-pink-500 via-purple-500 to-cyan-500">DsRec</span>
                <span class="text-xs align-top bg-white/10 px-1 rounded ml-1 text-gray-400">V2</span>
            </h2>
        </div>
        <nav class="flex-1 px-4 space-y-1 mt-6 overflow-y-auto">
            <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-4">Main Menu</div>
            <a href="main.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path></svg>
                Overview
            </a>
            <a href="profile.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
                My Profile
            </a>
            <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-8">Connect</div>
            <a href="search_friends.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
                Find Friends
            </a>
            <a href="view_requests.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path></svg>
                Friend Requests
            </a>
            <a href="my_friends.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path></svg>
                My Connections
            </a>
            <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-8">Explore</div>
            <a href="products.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"></path></svg>
                Browse Products
            </a>
            <a href="recommendations.jsp" class="nav-item active flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.54 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.784.57-1.838-.197-1.539-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"></path></svg>
                For You
            </a>
        </nav>
        <div class="p-6 mt-auto">
            <a href="../index.jsp" class="group flex items-center justify-center space-x-2 w-full py-3 rounded-xl bg-red-500/10 border border-red-500/20 text-red-500 hover:bg-red-500 hover:text-white transition-all duration-300">
                <span class="font-bold text-sm">Log Out</span>
            </a>
        </div>
    </aside>

    <main class="flex-1 md:ml-72 p-12 overflow-y-auto h-screen">
        <h1 class="text-4xl font-bold mb-2 text-transparent bg-clip-text bg-gradient-to-r from-cyan-400 to-pink-400">Recommended For You</h1>
        <p class="text-gray-400 mb-12 text-lg">Hand-picked suggestions from your connections.</p>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-10">
            <%
                try {
                    if(connection != null) {
                        String query = "select r.*, p.title, p.price, p.category from recommendations r join products p on r.product_id = p.id where r.user_to='" + uname + "' order by r.dt desc";
                        Statement st = connection.createStatement();
                        ResultSet rs = st.executeQuery(query);
                        boolean found = false;
                        while(rs.next()) {
                            found = true;
                            String fromUser = rs.getString("user_from");
                            String pname = rs.getString("title");
                            String price = rs.getString("price");
                            String pid = rs.getString("product_id");
            %>
                            <div class="glass-panel rounded-3xl overflow-hidden group hover:border-cyan-500/50 transition-all duration-500">
                                <div class="h-64 overflow-hidden relative">
                                    <img src="../images.jsp?imgid=<%= pid %>" class="w-full h-full object-cover transform group-hover:scale-110 transition duration-700">
                                    <div class="absolute top-4 right-4 bg-black/80 backdrop-blur-md px-3 py-1.5 rounded-xl text-[10px] font-bold text-cyan-400 ring-1 ring-cyan-500/30 tracking-widest uppercase">
                                        BY <%= fromUser %>
                                    </div>
                                </div>
                                <div class="p-8">
                                    <h3 class="font-bold text-2xl mb-2 text-white"><%= pname %></h3>
                                    <span class="text-pink-400 font-bold text-xl">$<%= price %></span>
                                    <div class="mt-8">
                                        <a href="product_details.jsp?id=<%= pid %>" class="block w-full text-center py-4 bg-cyan-600/10 hover:bg-cyan-600/20 text-cyan-400 rounded-2xl font-bold transition-all border border-cyan-500/20">View Recommendation</a>
                                    </div>
                                </div>
                            </div>
            <%
                        }
                        if(!found) {
            %>
                            <div class="col-span-full py-20 glass-panel rounded-[40px] text-center">
                                <div class="text-gray-500 mb-4 inline-block p-4 bg-white/5 rounded-full">
                                    <svg class="w-12 h-12" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path></svg>
                                </div>
                                <h3 class="text-xl font-bold text-gray-300">No Recommendations Yet</h3>
                                <p class="text-gray-500 mt-2">Try connecting with more friends to see what they're loving!</p>
                            </div>
            <%
                        }
                    }
                } catch(Exception e) { out.println("Error: " + e.getMessage()); }
            %>
        </div>
    </main>
</body>
</html>
