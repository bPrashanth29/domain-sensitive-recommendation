<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Domain Sensitive Recommendation | Modern V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link
        href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Inter:wght@300;400;600&display=swap"
        rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #1a1c2c 0%, #4a192c 100%);
        }

        .glass {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        h1,
        h2,
        h3 {
            font-family: 'Orbitron', sans-serif;
        }
    </style>
</head>

<body class="min-h-screen text-white flex flex-col">

    <!-- Navbar -->
    <nav class="w-full glass fixed top-0 z-50">
        <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
            <div class="flex items-center space-x-2">
                <div class="w-8 h-8 bg-gradient-to-tr from-pink-500 to-violet-500 rounded-lg"></div>
                <span class="text-xl font-bold tracking-wider">DsRec <span class="text-pink-500">V2</span></span>
            </div>
            <div class="hidden md:flex space-x-8 text-sm font-medium">
                <a href="index.jsp" class="hover:text-pink-400 transition">Home</a>
                <a href="user/login.jsp" class="hover:text-pink-400 transition">User</a>
                <a href="admin/login.jsp" class="hover:text-pink-400 transition">Admin</a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <main class="flex-grow flex items-center justify-center px-6 pt-20">
        <div class="max-w-4xl w-full grid md:grid-cols-2 gap-12 items-center">

            <div class="space-y-6">
                <div
                    class="inline-block px-3 py-1 rounded-full bg-pink-500/20 text-pink-300 text-xs font-bold tracking-widest border border-pink-500/30">
                    RECOMMENDATION SYSTEM
                </div>
                <h1 class="text-5xl md:text-6xl font-bold leading-tight">
                    Discover <br />
                    <span class="text-transparent bg-clip-text bg-gradient-to-r from-pink-400 to-violet-400">
                        What You Love
                    </span>
                </h1>
                <p class="text-gray-300 text-lg leading-relaxed">
                    A domain-sensitive recommendation engine utilizing user-item subgroup analysis to deliver
                    hyper-personalized suggestions across categories.
                </p>

                <div class="flex flex-col sm:flex-row gap-4 pt-4">
                    <a href="user/login.jsp"
                        class="px-8 py-3 bg-gradient-to-r from-pink-600 to-violet-600 rounded-xl font-bold hover:shadow-lg hover:shadow-pink-500/30 transition transform hover:-translate-y-1 text-center">
                        User Login
                    </a>
                    <a href="admin/login.jsp"
                        class="px-8 py-3 glass rounded-xl font-bold hover:bg-white/10 transition text-center">
                        Admin Portal
                    </a>
                </div>
            </div>

            <div class="relative hidden md:block">
                <div
                    class="absolute -inset-4 bg-gradient-to-r from-pink-500 to-violet-500 rounded-full blur-3xl opacity-30 animate-pulse">
                </div>
                <div class="glass p-6 rounded-2xl relative transform rotate-3 hover:rotate-0 transition duration-500">
                    <div class="flex items-center space-x-4 mb-4">
                        <div class="w-12 h-12 rounded-full bg-gray-700"></div>
                        <div>
                            <div class="h-2 w-32 bg-gray-600 rounded"></div>
                            <div class="h-2 w-20 bg-gray-700 rounded mt-2"></div>
                        </div>
                    </div>
                    <div class="h-32 bg-gray-800 rounded-xl mb-4"></div>
                    <div class="flex gap-2">
                        <div class="h-8 flex-1 bg-pink-600/20 rounded-lg"></div>
                        <div class="h-8 flex-1 bg-violet-600/20 rounded-lg"></div>
                    </div>
                </div>
            </div>

        </div>
    </main>

    <!-- DB Status Check (Invisible/Subtle) -->
    <div class="absolute bottom-4 right-4 text-xs text-gray-500">
        <%@ include file="db/db_connect.jsp" %>
            <% if(connection !=null) { %>
                <span class="text-green-500">● System Online</span>
                <% } else { %>
                    <span class="text-red-500">● System Offline</span>
                    <% } %>
    </div>

</body>

</html>