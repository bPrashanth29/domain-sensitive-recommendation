<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Admin Login | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #1a1c2c;
        }
    </style>
</head>

<body
    class="min-h-screen text-white flex items-center justify-center bg-gradient-to-tl from-gray-900 via-gray-800 to-black">

    <div
        class="w-full max-w-md p-8 bg-white/5 backdrop-blur-lg border border-red-500/20 rounded-2xl shadow-2xl relative overflow-hidden">
        <div class="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-red-500 to-orange-500"></div>

        <div class="text-center mb-8 pt-4">
            <h2 class="text-3xl font-bold text-white tracking-wide">Admin Portal</h2>
            <p class="text-gray-400 mt-2 text-sm">System Management Access</p>
        </div>

        <form action="../auth_admin_login.jsp" method="post" class="space-y-6">
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Username</label>
                <input type="text" name="userid" required
                    class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Password</label>
                <input type="password" name="pass" required
                    class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
            </div>

            <button type="submit"
                class="w-full bg-gradient-to-r from-red-600 to-orange-600 font-bold py-3 rounded-lg hover:shadow-lg hover:shadow-red-500/20 transition transform hover:-translate-y-0.5">
                Authenticate
            </button>
        </form>

        <div class="mt-8 text-center">
            <a href="../index.jsp" class="text-gray-600 text-xs hover:text-gray-400">← Back to Home</a>
        </div>
    </div>

</body>

</html>