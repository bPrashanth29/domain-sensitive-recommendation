<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Create Account | DsRec V2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <script>
        // Simple client-side validation for image preview
        function previewImage(event) {
            const reader = new FileReader();
            reader.onload = function () {
                const output = document.getElementById('image_preview');
                output.src = reader.result;
                output.classList.remove('hidden');
            };
            reader.readAsDataURL(event.target.files[0]);
        }
    </script>
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #1a1c2c;
        }
    </style>
</head>

<body class="min-h-screen text-white flex items-center justify-center bg-gradient-to-br from-gray-900 to-black py-12">

    <div class="w-full max-w-2xl p-8 bg-white/5 backdrop-blur-lg border border-white/10 rounded-2xl shadow-2xl">
        <div class="text-center mb-8">
            <h2 class="text-3xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-pink-400 to-violet-400">
                Join DsRec V2</h2>
            <p class="text-gray-400 mt-2">Create your profile to get personalized recommendations</p>
        </div>

        <form action="../auth_user_register.jsp" method="post" enctype="multipart/form-data" class="space-y-6">

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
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
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label class="block text-sm font-medium text-gray-300 mb-2">Email Address</label>
                    <input type="email" name="email" required
                        class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition" />
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-300 mb-2">Mobile Number</label>
                    <input type="text" name="mobile" required
                        class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition" />
                </div>
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Address</label>
                <textarea name="address" rows="2" required
                    class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition"></textarea>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label class="block text-sm font-medium text-gray-300 mb-2">Date of Birth</label>
                    <input type="date" name="dob" required
                        class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition placeholder-gray-500" />
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-300 mb-2">Gender</label>
                    <select name="gender"
                        class="w-full bg-black/20 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-pink-500 transition appearance-none">
                        <option value="Male" class="bg-gray-800">Male</option>
                        <option value="Female" class="bg-gray-800">Female</option>
                        <option value="Other" class="bg-gray-800">Other</option>
                    </select>
                </div>
            </div>

            <div class="mt-4">
                <label class="block text-sm font-medium text-gray-300 mb-2">Profile Picture</label>
                <div class="flex items-center space-x-4">
                    <label
                        class="cursor-pointer bg-gray-800 hover:bg-gray-700 text-white py-2 px-4 rounded-lg border border-gray-600 transition">
                        <span>Select Image</span>
                        <input type="file" name="pic" accept="image/*" class="hidden" onchange="previewImage(event)">
                    </label>
                    <img id="image_preview" class="hidden w-10 h-10 rounded-full object-cover border border-white/20" />
                </div>
            </div>

            <button type="submit"
                class="w-full bg-gradient-to-r from-pink-600 to-violet-600 font-bold py-3 rounded-lg hover:shadow-lg hover:shadow-pink-500/20 transition transform hover:-translate-y-0.5 mt-8">
                Create Account
            </button>
        </form>

        <div class="mt-6 text-center text-sm text-gray-400">
            Already have an account? <a href="login.jsp" class="text-pink-400 hover:text-pink-300">Login here</a>
        </div>
    </div>

</body>

</html>