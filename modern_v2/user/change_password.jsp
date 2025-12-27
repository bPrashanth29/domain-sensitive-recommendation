<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Change Password | DsRec V2</title>
            <script src="https://cdn.tailwindcss.com"></script>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                rel="stylesheet">
            <style>
                body {
                    font-family: 'Outfit', sans-serif;
                    background: #000;
                }

                .glass-panel {
                    background: rgba(10, 10, 10, 0.8);
                    backdrop-filter: blur(20px);
                    border: 1px solid rgba(255, 255, 255, 0.08);
                }

                .neon-text {
                    text-shadow: 0 0 10px rgba(236, 72, 153, 0.5);
                }

                input {
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    color: white;
                }

                input:focus {
                    outline: none;
                    border-color: #ec4899;
                    box-shadow: 0 0 10px rgba(236, 72, 153, 0.2);
                }
            </style>
        </head>

        <body class="min-h-screen text-white bg-black flex items-center justify-center relative overflow-hidden">

            <!-- Background Accents -->
            <div
                class="absolute top-0 right-0 w-96 h-96 bg-purple-600/20 rounded-full blur-3xl pointer-events-none translate-x-1/2 -translate-y-1/2">
            </div>
            <div
                class="absolute bottom-0 left-0 w-96 h-96 bg-pink-600/20 rounded-full blur-3xl pointer-events-none -translate-x-1/2 translate-y-1/2">
            </div>

            <% String uname=(String) session.getAttribute("uname"); if(uname==null) {
                response.sendRedirect("../user/login.jsp"); return; } String msg=request.getParameter("msg"); %>

                <div class="w-full max-w-md p-8 rounded-3xl glass-panel relative z-10 mx-4">
                    <h2 class="text-3xl font-bold mb-8 text-center"><span
                            class="neon-text text-transparent bg-clip-text bg-gradient-to-r from-pink-500 to-violet-500">Security</span>
                    </h2>

                    <% if("mismatch".equals(msg)) { %>
                        <div
                            class="mb-4 p-3 bg-red-500/20 border border-red-500/30 rounded text-red-300 text-sm text-center">
                            Passwords do not match!</div>
                        <% } else if("wrong".equals(msg)) { %>
                            <div
                                class="mb-4 p-3 bg-red-500/20 border border-red-500/30 rounded text-red-300 text-sm text-center">
                                Incorrect old password!</div>
                            <% } %>

                                <form action="auth_change_password.jsp" method="post" class="space-y-6">
                                    <div>
                                        <label
                                            class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Current
                                            Password</label>
                                        <input type="password" name="oldpass" class="w-full p-3 rounded-xl" required>
                                    </div>
                                    <div>
                                        <label
                                            class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">New
                                            Password</label>
                                        <input type="password" name="newpass" class="w-full p-3 rounded-xl" required>
                                    </div>
                                    <div>
                                        <label
                                            class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Confirm
                                            New Password</label>
                                        <input type="password" name="confpass" class="w-full p-3 rounded-xl" required>
                                    </div>

                                    <div class="flex gap-4 pt-4">
                                        <button type="submit"
                                            class="flex-1 bg-gradient-to-r from-pink-600 to-violet-600 hover:scale-[1.02] transition-transform py-3 rounded-xl font-bold shadow-lg shadow-pink-500/25">Update
                                            Password</button>
                                        <a href="profile.jsp"
                                            class="flex-1 text-center bg-white/5 hover:bg-white/10 py-3 rounded-xl font-bold transition-colors border border-white/10">Cancel</a>
                                    </div>
                                </form>
                </div>

        </body>

        </html>