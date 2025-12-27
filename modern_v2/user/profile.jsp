<%@ page import="java.sql.*" %>
<%@ include file="../db/db_connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { 
            font-family: 'Outfit', sans-serif; 
            background-color: #000000;
            background-image: 
                radial-gradient(circle at 10% 20%, rgba(236, 72, 153, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 90% 80%, rgba(139, 92, 246, 0.1) 0%, transparent 50%);
            background-attachment: fixed;
        }
        .glass-panel { 
            background: rgba(10, 10, 10, 0.6); 
            backdrop-filter: blur(20px); 
            border: 1px solid rgba(255, 255, 255, 0.08); 
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
        }
        .nav-item { transition: all 0.3s; }
        .nav-item:hover { background: rgba(236, 72, 153, 0.1); transform: translateX(4px); }
        .nav-item.active { background: linear-gradient(90deg, rgba(236, 72, 153, 0.2) 0%, transparent 100%); border-left: 3px solid #ec4899; color: #fff; }
        @keyframes slideIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        .animate-enter { animation: slideIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards; opacity: 0; }
    </style>
</head>
<body class="min-h-screen text-white flex overflow-hidden">
    <%
      String uname = (String) session.getAttribute("uname");
      if(uname == null) { response.sendRedirect("login.jsp"); return; }
      String email="", mobile="", address="", dob="", gender="", image="";
      try {
          if(connection != null) {
              Statement st = connection.createStatement();
              ResultSet rs = st.executeQuery("select * from user where username='" + uname + "'");
              if(rs.next()) {
                  try { email = rs.getString("email"); } catch(Exception e) { email = rs.getString(4); }
                  try { mobile = rs.getString("mobile"); } catch(Exception e) { mobile = rs.getString(5); }
                  try { address = rs.getString("address"); } catch(Exception e) { address = rs.getString(6); }
                  try { dob = rs.getString("dob"); } catch(Exception e) { dob = rs.getString(7); }
                  try { gender = rs.getString("gender"); } catch(Exception e) { gender = rs.getString(8); }
                  try { image = rs.getString("image"); } catch(Exception e) { image = rs.getString(10); }
                  if(image == null || image.trim().equals("")) image = "default.png";
              }
          }
      } catch(Exception e) { out.println("Error: " + e.getMessage()); }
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
            <a href="profile.jsp" class="nav-item active flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium">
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
            <a href="recommendations.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.54 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.784.57-1.838-.197-1.539-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"></path></svg>
                For You
            </a>
        </nav>
        <div class="p-6 mt-auto">
             <a href="../index.jsp" class="flex items-center justify-center space-x-2 w-full py-3 rounded-xl bg-red-500/10 border border-red-500/20 text-red-500 hover:bg-red-500 hover:text-white transition-all duration-300"><span class="font-bold text-sm">Log Out</span></a>
        </div>
    </aside>

    <main class="flex-1 md:ml-72 p-8 lg:p-12 overflow-y-auto h-screen">
        <h1 class="text-4xl font-bold mb-8 animate-enter">User Profile</h1>
        <div class="glass-panel rounded-[2rem] p-10 lg:p-16 max-w-5xl animate-enter delay-100 flex flex-col md:flex-row gap-16 items-center md:items-start relative overflow-hidden">
            <div class="absolute top-0 right-0 w-80 h-80 bg-pink-600/10 rounded-full blur-[100px] pointer-events-none"></div>
            <div class="flex-shrink-0 text-center relative z-10">
                <div class="w-56 h-56 rounded-full p-1.5 bg-gradient-to-tr from-pink-500 via-purple-500 to-cyan-500 mb-8 mx-auto shadow-2xl">
                    <img src="../gallery/<%= image %>" class="w-full h-full object-cover rounded-full border-[6px] border-black" alt="Profile">
                </div>
                <h2 class="text-4xl font-bold mb-3 tracking-tight"><%= uname %></h2>
                <div class="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 text-xs font-bold tracking-widest uppercase">
                    <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse"></span>
                    Verified Account
                </div>
            </div>
            
            <div class="flex-grow w-full relative z-10">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-x-12 gap-y-10">
                    <div class="space-y-1.5 group">
                        <label class="block text-[10px] uppercase text-gray-500 font-bold tracking-widest group-hover:text-pink-400 transition-colors">Email Address</label>
                        <div class="text-xl text-white font-medium border-b border-white/5 pb-3 group-hover:border-pink-500/30 transition-all"><%= email %></div>
                    </div>
                    <div class="space-y-1.5 group">
                        <label class="block text-[10px] uppercase text-gray-500 font-bold tracking-widest group-hover:text-pink-400 transition-colors">Mobile Number</label>
                        <div class="text-xl text-white font-medium border-b border-white/5 pb-3 group-hover:border-pink-500/30 transition-all"><%= mobile %></div>
                    </div>
                    <div class="space-y-1.5 group">
                        <label class="block text-[10px] uppercase text-gray-500 font-bold tracking-widest group-hover:text-pink-400 transition-colors">Date of Birth</label>
                        <div class="text-xl text-white font-medium border-b border-white/5 pb-3 group-hover:border-pink-500/30 transition-all"><%= dob %></div>
                    </div>
                    <div class="space-y-1.5 group">
                        <label class="block text-[10px] uppercase text-gray-500 font-bold tracking-widest group-hover:text-pink-400 transition-colors">Gender</label>
                        <div class="text-xl text-white font-medium border-b border-white/5 pb-3 group-hover:border-pink-500/30 transition-all capitalize"><%= gender %></div>
                    </div>
                    <div class="md:col-span-2 space-y-1.5 group">
                        <label class="block text-[10px] uppercase text-gray-500 font-bold tracking-widest group-hover:text-pink-400 transition-colors">Home Address</label>
                        <div class="text-xl text-white font-medium border-b border-white/5 pb-3 group-hover:border-pink-500/30 transition-all"><%= address %></div>
                    </div>
                </div>

                <div class="mt-16 flex flex-wrap gap-5">
                    <a href="edit_profile.jsp" class="px-10 py-4 bg-gradient-to-r from-pink-600 to-violet-600 rounded-2xl font-bold hover:shadow-[0_0_30px_rgba(236,72,153,0.3)] hover:scale-[1.03] active:scale-95 transition-all duration-300">
                        Edit Profile Details
                    </a>
                    <a href="change_password.jsp" class="px-10 py-4 glass-panel border border-white/10 rounded-2xl font-bold hover:bg-white/5 hover:border-white/20 active:scale-95 transition-all duration-300">
                        Security Settings
                    </a>
                </div>
            </div>
        </div>
    </main>
</body>
</html>
