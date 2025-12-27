<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Add Product | Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #0f1115;
        }
    </style>
</head>

<body class="min-h-screen text-white bg-gradient-to-br from-black via-gray-900 to-gray-800 flex">

    <% String admin=(String) session.getAttribute("admin"); if(admin==null) { response.sendRedirect("login.jsp");
        return; } %>

        <!-- Reusing Sidebar (Ideally this would be a JSP include) -->
        <aside
            class="w-64 min-h-screen fixed left-0 top-0 z-20 hidden md:block border-r border-red-500/10 bg-black/40 backdrop-blur-md">
            <div class="p-6 border-b border-red-500/10">
                <h2 class="text-2xl font-bold text-red-500 tracking-wider">DsRec <span
                        class="text-white text-base font-light">Admin</span></h2>
            </div>
            <nav class="p-4 space-y-2">
                <!-- Navigation Links -->
                <a href="main.jsp"
                    class="block px-4 py-2 rounded-lg hover:bg-white/5 text-gray-400 hover:text-white transition">Dashboard</a>
                <a href="add_product.jsp"
                    class="block px-4 py-2 rounded-lg bg-red-600/10 text-red-500 border border-red-500/20">Add
                    Products</a>
                <a href="../index.jsp"
                    class="block mt-8 px-4 py-3 rounded-lg border border-gray-700 text-gray-400 hover:bg-gray-800 text-center transition">Log
                    Out</a>
            </nav>
        </aside>

        <main class="flex-1 md:ml-64 p-8">
            <header class="mb-8">
                <h1 class="text-3xl font-bold">Add New Product</h1>
                <p class="text-gray-400 text-sm mt-1">Upload items to the recommendation engine</p>
            </header>

            <div class="w-full max-w-3xl bg-white/5 backdrop-blur-lg border border-white/10 rounded-2xl p-8">
                <form action="auth_add_product.jsp" method="post" enctype="multipart/form-data" class="space-y-6">

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Product Name</label>
                            <input type="text" name="pname" required
                                class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Color</label>
                            <input type="text" name="color" required
                                class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-300 mb-2">Description</label>
                        <textarea name="desc" rows="3" required
                            class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition"></textarea>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Price ($)</label>
                            <input type="number" name="price" required
                                class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Uses</label>
                            <input type="text" name="uses" required
                                class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition" />
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Category</label>
                            <select name="type"
                                class="w-full bg-black/40 border border-gray-700 rounded-lg px-4 py-3 text-white focus:outline-none focus:border-red-500 transition appearance-none">
                                <option value="Electronics" class="bg-gray-800">Electronics</option>
                                <option value="Clothing" class="bg-gray-800">Clothing</option>
                                <option value="Home" class="bg-gray-800">Home</option>
                                <option value="Books" class="bg-gray-800">Books</option>
                            </select>
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-300 mb-2">Product Image</label>
                            <input type="file" name="pic" accept="image/*" required
                                class="block w-full text-sm text-gray-400 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-sm file:font-semibold file:bg-red-600 file:text-white hover:file:bg-red-700" />
                        </div>
                    </div>

                    <button type="submit"
                        class="w-full bg-red-600 font-bold py-3 rounded-lg hover:bg-red-500 transition shadow-lg shadow-red-500/20 mt-4">
                        Add Product
                    </button>
                </form>
            </div>
        </main>
</body>

</html>