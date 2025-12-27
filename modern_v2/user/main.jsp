<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="org.json.*" %>
<%@ include file="../db/db_connect.jsp" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>User Dashboard | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Outfit', sans-serif;
            background-color: #000000;
            background-image:
                radial-gradient(circle at 50% 0%, rgba(236, 72, 153, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 80% 50%, rgba(139, 92, 246, 0.15) 0%, transparent 50%);
            background-attachment: fixed;
        }

        .glass-panel {
            background: rgba(10, 10, 10, 0.6);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
        }

        .nav-item {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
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

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .animate-enter {
            animation: slideIn 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            opacity: 0;
        }
        
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: rgba(255, 255, 255, 0.1); border-radius: 10px; }
    </style>
</head>

<body class="min-h-screen text-white flex overflow-hidden">
    <% 
        String uname = (String) session.getAttribute("uname"); 
        if(uname == null) {
            response.sendRedirect("login.jsp"); 
            return; 
        } 
        
        int totalProducts = 0;
        int activeConnections = 0;
        int interestsTracked = 0;
        
        // Data for charts
        Map<String, Integer> domainDistribution = new LinkedHashMap<>();
        Map<String, Integer> interestDistribution = new LinkedHashMap<>();
        
        try {
            if(connection != null) {
                // Metrics
                ResultSet rs1 = connection.createStatement().executeQuery("select count(*) from products");
                if(rs1.next()) totalProducts = rs1.getInt(1);
                
                ResultSet rs2 = connection.createStatement().executeQuery("select count(*) from req_response where (request_from='" + uname + "' or request_to='" + uname + "') and status='Authorized'");
                if(rs2.next()) activeConnections = rs2.getInt(1);
                
                ResultSet rs3 = connection.createStatement().executeQuery("select count(*) from likes where user='" + uname + "'");
                if(rs3.next()) interestsTracked = rs3.getInt(1);
                
                // Domain Growth Data
                ResultSet rsDist = connection.createStatement().executeQuery("select category, count(*) from products group by category order by count(*) desc limit 5");
                while(rsDist.next()) domainDistribution.put(rsDist.getString(1), rsDist.getInt(2));
                
                // Interest Profile Data
                ResultSet rsInt = connection.createStatement().executeQuery("select category, count(*) from likes where user='" + uname + "' group by category");
                while(rsInt.next()) interestDistribution.put(rsInt.getString(1), rsInt.getInt(2));
            }
        } catch(Exception e) {
            // Stats handling
        }
    %>
    <!-- Sidebar -->
    <aside class="w-72 glass-panel min-h-screen fixed left-0 top-0 z-50 hidden md:flex flex-col border-r-0">
        <div class="p-8 pb-4">
            <h2 class="text-3xl font-bold tracking-tighter">
                <span class="text-transparent bg-clip-text bg-gradient-to-r from-pink-500 via-purple-500 to-cyan-500">DsRec</span>
                <span class="text-xs align-top bg-white/10 px-1 rounded ml-1 text-gray-400">V2</span>
            </h2>
        </div>

        <nav class="flex-1 px-4 space-y-1 mt-6 overflow-y-auto">
            <div class="px-4 text-[10px] font-bold text-gray-500 uppercase tracking-widest mb-2 mt-4">Main Menu</div>
            <a href="main.jsp" class="nav-item active flex items-center gap-3 px-4 py-3 rounded-lg text-sm font-medium">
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
            <a href="recommendations.jsp" class="nav-item flex items-center gap-3 px-4 py-3 rounded-lg text-gray-400 text-sm font-medium">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.54 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.784.57-1.838-.197-1.539-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"></path></svg>
                For You
            </a>
        </nav>

        <div class="p-6 mt-auto">
            <a href="../index.jsp" class="flex items-center justify-center space-x-2 w-full py-3 rounded-xl bg-red-500/10 border border-red-500/20 text-red-500 hover:bg-red-500 hover:text-white transition-all duration-300">
                <span class="font-bold text-sm">Log Out</span>
            </a>
        </div>
    </aside>

    <main class="flex-1 md:ml-72 p-10 lg:p-14 overflow-y-auto h-screen">
        <header class="mb-14 animate-enter flex flex-col lg:flex-row lg:items-end justify-between gap-6">
            <div>
                <h1 class="text-6xl font-black tracking-tighter">Hello, <span class="text-transparent bg-clip-text bg-gradient-to-r from-pink-500 via-purple-500 to-indigo-500"><%= uname %></span></h1>
                <p class="text-gray-500 mt-3 text-xl font-medium">Real-time Domain Analytics & Personalized Subgroup Insights.</p>
            </div>
            <div class="flex gap-4">
                <div class="px-5 py-2.5 rounded-2xl glass-panel text-xs font-bold tracking-widest uppercase text-emerald-400 border-emerald-500/20 flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                    Live System Sync
                </div>
            </div>
        </header>

        <!-- Dynamic Stats Suite -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8 mb-14 animate-enter delay-100">
            <div class="glass-panel p-8 rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
                <div class="absolute -right-6 -top-6 w-32 h-32 bg-pink-500/10 rounded-full group-hover:scale-110 transition-transform duration-700 blur-2xl"></div>
                <div class="text-[10px] font-black text-pink-500 uppercase tracking-[0.2em] mb-3">Product Universe</div>
                <div class="text-5xl font-black tracking-tight mb-2"><%= totalProducts %></div>
                <p class="text-sm text-gray-500 font-medium">Dynamic catalog size across all verified domains.</p>
            </div>
            <div class="glass-panel p-8 rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
                <div class="absolute -right-6 -top-6 w-32 h-32 bg-cyan-500/10 rounded-full group-hover:scale-110 transition-transform duration-700 blur-2xl"></div>
                <div class="text-[10px] font-black text-cyan-400 uppercase tracking-[0.2em] mb-3">Network Density</div>
                <div class="text-5xl font-black tracking-tight mb-2"><%= activeConnections %></div>
                <p class="text-sm text-gray-500 font-medium">Authorized peer-to-peer recommendation nodes.</p>
            </div>
            <div class="glass-panel p-8 rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
                <div class="absolute -right-6 -top-6 w-32 h-32 bg-indigo-500/10 rounded-full group-hover:scale-110 transition-transform duration-700 blur-2xl"></div>
                <div class="text-[10px] font-black text-indigo-400 uppercase tracking-[0.2em] mb-3">Interest Index</div>
                <div class="text-5xl font-black tracking-tight mb-2"><%= interestsTracked %></div>
                <p class="text-sm text-gray-500 font-medium">Personal affinity markers for subgroup analysis.</p>
            </div>
        </div>

        <!-- Real-time Analytics Engine -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8 mb-14 animate-enter delay-200">
            <!-- Domain Growth Chart -->
            <div class="lg:col-span-2 glass-panel p-10 rounded-[3rem] relative overflow-hidden flex flex-col">
                <div class="flex items-center justify-between mb-10">
                    <div>
                        <h2 class="text-2xl font-bold tracking-tight">Domain Distribution</h2>
                        <p class="text-gray-500 text-sm">Quantifying item volume per categorized domain.</p>
                    </div>
                </div>
                <div class="flex-grow min-h-[300px]">
                    <canvas id="domainChart"></canvas>
                </div>
            </div>

            <!-- Interest Profile (Polar Area) -->
            <div class="glass-panel p-10 rounded-[3rem] relative overflow-hidden flex flex-col items-center">
                <div class="w-full text-center mb-10">
                    <h2 class="text-2xl font-bold tracking-tight">Your DsRec Profile</h2>
                    <p class="text-gray-500 text-sm">Personal interest distribution heatmap.</p>
                </div>
                <div class="w-full flex-grow flex items-center justify-center">
                    <canvas id="interestChart" class="max-w-[240px]"></canvas>
                </div>
                <% if(interestDistribution.isEmpty()) { %>
                    <div class="absolute inset-0 flex items-center justify-center bg-black/60 backdrop-blur-sm rounded-[3rem]">
                        <p class="text-gray-400 font-bold text-sm px-10 text-center">Start liking products to build your profile.</p>
                    </div>
                <% } %>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-8 animate-enter delay-300">
            <!-- Subgroup Insights -->
            <div class="glass-panel p-10 rounded-[3rem] relative overflow-hidden border-indigo-500/20">
                <div class="absolute top-0 right-0 w-40 h-40 bg-indigo-500/10 rounded-full blur-[100px] pointer-events-none"></div>
                <div class="flex items-center gap-5 mb-8">
                    <div class="w-14 h-14 bg-indigo-500/10 rounded-2xl flex items-center justify-center text-indigo-400 shadow-xl shadow-indigo-500/20">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.642.321a2 2 0 01-1.584 0l-.642-.321a6 6 0 00-3.86-.517l-2.387.477a2 2 0 00-1.022.547l-.271.135a2 2 0 00-1.106 1.789V19a2 2 0 002 2h1c1.104 0 2-.896 2-2v-2a2 2 0 10-4 0v2m7-6.5C12.115 11.234 14.155 10.518 16 10.518c1.845 0 3.845.716 4.965 1.748M12 17a3 3 0 11-6 0 3 3 0 016 0zm0-9V4m0 0L9 7m3-3l3 3"></path></svg>
                    </div>
                    <h3 class="text-2xl font-bold tracking-tight">Active Subgroup Logic</h3>
                </div>
                <div class="space-y-6">
                    <div class="p-6 bg-white/5 rounded-3xl border border-white/5">
                        <div class="text-[10px] font-bold text-emerald-400 uppercase tracking-widest mb-2">Current Domain Focus</div>
                        <div class="text-lg font-bold">
                            <% 
                                String topInt = "Analyzing Data...";
                                if(!interestDistribution.isEmpty()) {
                                    topInt = interestDistribution.keySet().iterator().next();
                                }
                            %>
                            Domain: <%= topInt %>
                        </div>
                        <p class="text-xs text-gray-500 mt-2">Based on weighted bi-clustering analysis of your interaction history.</p>
                    </div>
                    <p class="text-gray-400 text-sm leading-relaxed">
                        The <strong>DsRec Engine</strong> is currently mapping your preferences into clusters. It evaluates the subsets of users and items simultaneously to predict your next high-affinity interaction.
                    </p>
                </div>
            </div>

            <!-- Recent Activity Timeline -->
            <div class="glass-panel p-10 rounded-[3rem] relative overflow-hidden flex flex-col">
                <div class="flex items-center gap-5 mb-10">
                    <div class="w-14 h-14 bg-pink-500/10 rounded-2xl flex items-center justify-center text-pink-500 shadow-xl shadow-pink-500/20">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path></svg>
                    </div>
                    <h3 class="text-2xl font-bold tracking-tight">Network Activity</h3>
                </div>
                <div class="space-y-8 flex-grow">
                    <%
                        try {
                            ResultSet rsActivity = connection.createStatement().executeQuery("select user_from, product_id, dt from recommendations where user_to='" + uname + "' order by dt desc limit 3");
                            boolean hasActivity = false;
                            while(rsActivity.next()) {
                                hasActivity = true;
                                String from = rsActivity.getString(1);
                                String date = rsActivity.getString(3);
                    %>
                        <div class="flex gap-6 relative">
                            <div class="w-0.5 h-full absolute left-3 top-8 bg-gradient-to-b from-pink-500/50 to-transparent"></div>
                            <div class="w-6 h-6 rounded-full bg-pink-500 shrink-0 border-4 border-black relative z-10 shadow-[0_0_15px_rgba(236,72,153,0.5)]"></div>
                            <div>
                                <div class="text-sm font-bold text-white"><%= from %> recommended a product</div>
                                <div class="text-[10px] text-gray-500 font-bold tracking-widest uppercase mt-1">NEW SUGGESTION • <%= date %></div>
                            </div>
                        </div>
                    <%
                            }
                            if(!hasActivity) {
                    %>
                        <div class="flex flex-col items-center justify-center h-full text-center">
                            <div class="w-16 h-16 rounded-full bg-white/5 flex items-center justify-center text-gray-700 mb-4">
                                <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"></path></svg>
                            </div>
                            <p class="text-gray-500 font-bold text-xs uppercase tracking-widest">Awaiting interaction data...</p>
                        </div>
                    <%
                            }
                        } catch(Exception e) {}
                    %>
                </div>
            </div>
        </div>
    </main>

    <script>
        // Data Serialization from JSP
        const domainLabels = [<% for(String key : domainDistribution.keySet()) { %> '<%= key %>', <% } %>];
        const domainValues = [<% for(Integer val : domainDistribution.values()) { %> <%= val %>, <% } %>];
        
        const interestLabels = [<% for(String key : interestDistribution.keySet()) { %> '<%= key %>', <% } %>];
        const interestValues = [<% for(Integer val : interestDistribution.values()) { %> <%= val %>, <% } %>];

        // Chart Configurations
        const chartOptions = {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: { display: false },
                x: {
                    grid: { display: false },
                    ticks: { color: 'rgba(255,255,255,0.4)', font: { family: 'Outfit', weight: 'bold' } }
                }
            }
        };

        // Domain Chart (Main Bar Chart)
        new Chart(document.getElementById('domainChart'), {
            type: 'bar',
            data: {
                labels: domainLabels,
                datasets: [{
                    label: 'Product Count',
                    data: domainValues,
                    backgroundColor: 'rgba(236, 72, 153, 0.4)',
                    borderColor: '#ec4899',
                    borderWidth: 2,
                    borderRadius: 15,
                    barThickness: 45
                }]
            },
            options: chartOptions
        });

        // Interest Chart (Doughnut)
        new Chart(document.getElementById('interestChart'), {
            type: 'doughnut',
            data: {
                labels: interestLabels,
                datasets: [{
                    data: interestValues,
                    backgroundColor: [
                        'rgba(236, 72, 153, 0.6)',
                        'rgba(6, 182, 212, 0.6)',
                        'rgba(99, 102, 241, 0.6)',
                        'rgba(168, 85, 247, 0.6)'
                    ],
                    borderColor: 'rgba(255,255,255,0.1)',
                    borderWidth: 2,
                    hoverOffset: 20
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '75%',
                plugins: { legend: { display: false } }
            }
        });
    </script>
</body>
</html>
