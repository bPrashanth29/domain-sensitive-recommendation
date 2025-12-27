<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #0f1115;
        }

        .glass-panel {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
    </style>
</head>

<body class="min-h-screen text-white flex bg-gradient-to-br from-black via-gray-900 to-gray-800">

    <% String admin=(String) session.getAttribute("admin"); if(admin==null) { response.sendRedirect("login.jsp");
        return; } %>

        <!-- Sidebar -->
        <aside class="w-64 glass-panel min-h-screen fixed left-0 top-0 z-20 hidden md:block border-r border-red-500/10">
            <div class="p-6 border-b border-red-500/10">
                <h2 class="text-2xl font-bold text-red-500 tracking-wider">DsRec <span
                        class="text-white text-base font-light">Admin</span></h2>
            </div>
            <nav class="p-4 space-y-2">
                <a href="main.jsp"
                    class="block px-4 py-3 rounded-lg bg-red-600/10 text-red-500 border border-red-500/20">Dashboard</a>

                <div class="pt-4 pb-2 px-4 text-xs font-bold text-gray-500 uppercase tracking-wider">Management</div>
                <a href="add_product.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">Add
                    Products</a>
                <a href="view_products.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">View
                    Products</a>
                <a href="add_category.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">Categories</a>

                <div class="pt-4 pb-2 px-4 text-xs font-bold text-gray-500 uppercase tracking-wider">Users</div>
                <a href="users.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">Authorize
                    Users</a>
                <a href="user_activity.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">User
                    Activity</a>

                <div class="pt-4 pb-2 px-4 text-xs font-bold text-gray-500 uppercase tracking-wider">Analytics</div>
                <a href="rank_results.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">Rank
                    Results</a>

                <a href="../index.jsp"
                    class="block mt-8 px-4 py-3 rounded-lg border border-gray-700 text-gray-400 hover:bg-gray-800 text-center transition">Log
                    Out</a>
            </nav>
        </aside>

        <!-- Content -->
        <main class="flex-1 md:ml-64 p-8">
            <!-- Header -->
            <header class="flex justify-between items-center mb-8">
                <div>
                    <h1 class="text-3xl font-bold">Admin Console</h1>
                    <p class="text-gray-400 text-sm mt-1">System Overview & Management</p>
                </div>
                <div class="flex items-center space-x-4">
                    <span class="text-sm text-gray-400">Logged in as <strong class="text-white">
                            <%= admin %>
                        </strong></span>
                    <div class="h-10 w-10 rounded-lg bg-red-600 flex items-center justify-center font-bold">A</div>
                </div>
            </header>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                <div class="glass-panel p-6 rounded-xl border-l-4 border-l-blue-500">
                    <h4 class="text-gray-400 text-sm uppercase">Total Users</h4>
                    <div class="text-3xl font-bold mt-2">Active</div>
                </div>
                <div class="glass-panel p-6 rounded-xl border-l-4 border-l-green-500">
                    <h4 class="text-gray-400 text-sm uppercase">Products</h4>
                    <div class="text-3xl font-bold mt-2">Managed</div>
                </div>
                <div class="glass-panel p-6 rounded-xl border-l-4 border-l-pink-500">
                    <h4 class="text-gray-400 text-sm uppercase">Recommendations</h4>
                    <div class="text-3xl font-bold mt-2">Live</div>
                </div>
            </div>

            <!-- Info Section -->
            <div class="glass-panel p-8 rounded-2xl">
                <h3 class="text-xl font-bold mb-4 border-b border-gray-700 pb-2">System Status</h3>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
                    <div>
                        <h4 class="font-bold text-red-400 mb-2">Domain Detection Model</h4>
                        <p class="text-gray-400 text-sm leading-relaxed">
                            The clustering approach is active. User-Item subgroups are being analyzed to discover
                            meaningful domains based on rating matrices and contextual information.
                        </p>
                    </div>
                    <div>
                        <h4 class="font-bold text-blue-400 mb-2">Collaborative Filtering</h4>
                        <p class="text-gray-400 text-sm leading-relaxed">
                            Prediction engine is online. Matrix factorization terms are connecting properly to the
                            unified formulation.
                        </p>
                    </div>
                </div>
            </div>

        </main>

</body>

</html>