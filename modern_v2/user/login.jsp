<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>User Login | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #1a1c2c;
        }
    </style>
</head>

<body class="min-h-screen text-white flex items-center justify-center bg-gradient-to-br from-gray-900 to-black">

    <div class="w-full max-w-md p-8 bg-white/5 backdrop-blur-lg border border-white/10 rounded-2xl shadow-2xl">
        <div class="text-center mb-8">
            <h2 class="text-3xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-pink-400 to-violet-400">
                User Login</h2>
            <p class="text-gray-400 mt-2">Welcome back to DsRec V2</p>
        </div>

        <form action="../auth_user_login.jsp" method="post" class="space-y-6">
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Username</label>
                <input type="text" name="userid" required
                    class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition" />
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Password</label>
                <input type="password" name="pass" required
                    class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition" />
            </div>

            <button type="submit"
                class="w-full bg-gradient-to-r from-pink-600 to-violet-600 font-bold py-3 rounded-lg hover:shadow-lg hover:shadow-pink-500/20 transition transform hover:-translate-y-0.5">
                Sign In
            </button>
        </form>

        <div class="mt-6 text-center text-sm text-gray-400">
            Don't have an account? <a href="register.jsp" class="text-pink-400 hover:text-pink-300">Register here</a>
        </div>

        <div class="mt-4 text-center">
            <a href="../index.jsp" class="text-gray-500 text-xs hover:text-gray-300">← Back to Home</a>
        </div>
    </div>

</body>

</html>