<%@ page import="java.sql.*" %>
<%@ include file="../db/db_connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Friend Requests | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style> body { font-family: 'Outfit', sans-serif; background: #000; overflow-hidden; } .glass-panel { background: rgba(10,10,10,0.6); backdrop-filter: blur(20px); border: 1px solid rgba(255,255,255,0.08); } 
      .nav-item { transition: all 0.3s; }
      .nav-item:hover { background: rgba(236, 72, 153, 0.1); transform: translateX(4px); }
      .nav-item.active { background: linear-gradient(90deg, rgba(236, 72, 153, 0.2) 0%, transparent 100%); border-left: 3px solid #ec4899; color: #fff; }
    </style>
</head>
<body class="min-h-screen text-white bg-black flex overflow-hidden">
    <% String uname = (String) session.getAttribute("uname");
       if(uname == null) { response.sendRedirect("login.jsp"); return; } 
       String msg = request.getParameter("msg");
    %>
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
            <a href="view_requests.jsp" class="nav-item active flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium">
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
            <a href="recommendations.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.54 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.784.57-1.838-.197-1.539-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"></path></svg>
                For You
            </a>
        </nav>
        <div class="p-6 mt-auto">
             <a href="../index.jsp" class="flex items-center justify-center space-x-2 w-full py-3 rounded-xl bg-red-500/10 border border-red-500/20 text-red-500 hover:bg-red-500 hover:text-white transition-all duration-300"><span class="font-bold text-sm">Log Out</span></a>
        </div>
    </aside>

    <main class="flex-1 md:ml-72 p-12 overflow-y-auto h-screen">
        <h1 class="text-4xl font-bold mb-2 text-transparent bg-clip-text bg-gradient-to-r from-pink-400 to-cyan-400">Friend Requests</h1>
        <p class="text-gray-400 mb-12 text-lg">People who want to connect with you.</p>
        
        <% if("accepted".equals(msg)) { %>
            <div class="mb-8 p-5 bg-emerald-500/10 border border-emerald-500/20 rounded-2xl text-emerald-400 font-bold text-center animate-enter">New connection established!</div>
        <% } %>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
             <%
               try {
                   if(connection != null) {
                       Statement st = connection.createStatement();
                       ResultSet rs = st.executeQuery("select * from req_response where request_to='" + uname + "' and status='Waiting'");
                       boolean found = false;
                       while(rs.next()) {
                           found = true;
                           String fromUser = rs.getString("request_from");
                           String id = rs.getString("id");
             %>
             <div class="p-8 rounded-[2rem] glass-panel flex flex-col justify-between group hover:border-pink-500/30 transition-all duration-500 shadow-xl relative overflow-hidden">
                 <div class="flex items-center space-x-5 mb-8">
                     <div class="w-20 h-20 bg-gradient-to-tr from-pink-500 via-purple-500 to-violet-500 rounded-full p-1 shadow-2xl group-hover:scale-105 transition duration-500">
                        <img src="https://ui-avatars.com/api/?name=<%= fromUser %>&background=000&color=fff" class="w-full h-full rounded-full bg-black border-[3px] border-black">
                     </div>
                     <div>
                         <h3 class="font-bold text-2xl text-white tracking-tight"><%= fromUser %></h3>
                         <div class="inline-block px-3 py-1 rounded-full bg-pink-500/10 border border-pink-500/20 text-pink-400 text-[10px] font-black uppercase tracking-widest mt-1">Pending</div>
                     </div>
                 </div>
                 <div class="flex gap-4">
                     <a href="auth_accept_req.jsp?id=<%= id %>" class="flex-1 py-3.5 bg-gradient-to-r from-emerald-600 to-green-600 hover:shadow-lg hover:shadow-emerald-500/20 rounded-2xl text-center text-sm font-bold transition-all hover:scale-[1.03] active:scale-95">Accept</a>
                     <a href="#" class="flex-1 py-3.5 bg-white/5 hover:bg-white/10 border border-white/10 rounded-2xl text-center text-sm font-bold transition-all active:scale-95">Ignore</a>
                 </div>
             </div>
             <%
                       }
                       if(!found) {
             %>
              <div class="col-span-full py-20 glass-panel rounded-[40px] text-center">
                  <div class="w-16 h-16 bg-white/5 rounded-full flex items-center justify-center mx-auto mb-6">
                      <svg class="w-8 h-8 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path></svg>
                  </div>
                  <h3 class="text-2xl font-bold text-gray-300">All caught up!</h3>
                  <p class="text-gray-500 mt-2 text-lg">No pending requests at the moment.</p>
                  <a href="search_friends.jsp" class="inline-block mt-8 text-pink-500 font-bold hover:text-pink-400 transition-colors">Find new connections →</a>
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
