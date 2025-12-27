<%@ page import="java.sql.*" %>
<%@ include file="../db/db_connect.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Product Details | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: #000; }
        .glass-panel { background: rgba(10, 10, 10, 0.6); backdrop-filter: blur(20px); border: 1px solid rgba(255, 255, 255, 0.08); }
    </style>
</head>
<body class="min-h-screen text-white bg-black p-8">
<%
    String uname = (String) session.getAttribute("uname");
    if(uname == null) { response.sendRedirect("../user/login.jsp"); return; }
    String pid = request.getParameter("id");
    String pname = "", pdesc = "", pprice = "", ptype = "";
    try {
        if(connection != null) {
            Statement st = connection.createStatement();
            ResultSet rs = st.executeQuery("select * from products where id='" + pid + "'");
            if(rs.next()) {
                pname = rs.getString("title");
                pdesc = rs.getString("des");
                pprice = rs.getString("price");
                ptype = rs.getString("category");
            }
        }
    } catch(Exception e) { out.println(e); }
%>

<!-- Back Button - Positioned at top, outside product card -->
<div class="max-w-4xl mx-auto mb-6">
    <a href="products.jsp" class="inline-flex items-center gap-2 text-gray-400 hover:text-white transition group">
        <svg class="w-5 h-5 transform group-hover:-translate-x-1 transition" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
        </svg>
        <span class="font-medium">Back to Products</span>
    </a>
</div>

<!-- Product Details Card -->
<div class="glass-panel max-w-4xl mx-auto rounded-3xl overflow-hidden flex flex-col md:flex-row">
    <div class="w-full md:w-1/2 h-96 md:h-auto relative">
        <img src="../images.jsp?imgid=<%= pid %>" class="absolute inset-0 w-full h-full object-cover">
        <div class="absolute inset-0 bg-gradient-to-t from-black to-transparent md:hidden"></div>
    </div>
    <div class="w-full md:w-1/2 p-8 md:p-12 flex flex-col justify-center">
        <div class="mb-2 flex justify-between items-center">
            <span class="px-3 py-1 bg-white/10 rounded-full text-xs font-bold uppercase tracking-widest text-gray-400"><%= ptype %></span>
        </div>
        <h1 class="text-4xl font-bold mb-2 text-transparent bg-clip-text bg-gradient-to-r from-pink-400 to-violet-400"><%= pname %></h1>
        <p class="text-3xl font-bold text-white mb-6">$<%= pprice %></p>
        <p class="text-gray-400 mb-8 leading-relaxed"><%= pdesc %></p>
        <div class="flex gap-4">
            <a href="recommend_to_friend.jsp?pid=<%= pid %>&pname=<%= pname %>" class="flex-1 bg-gradient-to-r from-pink-600 to-violet-600 py-3 rounded-xl text-center font-bold shadow-lg shadow-pink-500/20 hover:scale-[1.02] transition-transform">Recommend to Friend</a>
            <button class="px-4 py-3 bg-white/10 rounded-xl hover:bg-white/20 transition">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
                </svg>
            </button>
        </div>
    </div>
</div>
</body>
</html>
