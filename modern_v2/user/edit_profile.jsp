<%@ page import="java.sql.*" %>
    <%@ include file="../db/db_connect.jsp" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Edit Profile | DsRec V2</title>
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

                input,
                select,
                textarea {
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    color: white;
                }

                input:focus,
                select:focus,
                textarea:focus {
                    outline: none;
                    border-color: #ec4899;
                    box-shadow: 0 0 10px rgba(236, 72, 153, 0.2);
                }
            </style>
        </head>

        <body class="min-h-screen text-white bg-black flex items-center justify-center relative overflow-hidden">

            <!-- Background Accents -->
            <div
                class="absolute top-0 left-0 w-96 h-96 bg-purple-600/20 rounded-full blur-3xl pointer-events-none -translate-x-1/2 -translate-y-1/2">
            </div>
            <div
                class="absolute bottom-0 right-0 w-96 h-96 bg-pink-600/20 rounded-full blur-3xl pointer-events-none translate-x-1/2 translate-y-1/2">
            </div>

            <% String uname=(String) session.getAttribute("uname"); if(uname==null) {
                response.sendRedirect("../user/login.jsp"); return; } String email="" , mobile="" , address="" , dob=""
                , gender="" ; try { if(connection !=null) { Statement st=connection.createStatement(); ResultSet
                rs=st.executeQuery("select * from user where username='" + uname + "'");
              if(rs.next()) {
                   // Fallback index matching profile.jsp fix
                  try { email = rs.getString(" email"); } catch(Exception e) { email=rs.getString(4); } try {
                mobile=rs.getString("mobile"); } catch(Exception e) { mobile=rs.getString(5); } try {
                address=rs.getString("address"); } catch(Exception e) { address=rs.getString(6); } try {
                dob=rs.getString("dob"); } catch(Exception e) { dob=rs.getString(7); } try {
                gender=rs.getString("gender"); } catch(Exception e) { gender=rs.getString(8); } } } } catch(Exception e)
                { out.println(e); } %>

                <div class="w-full max-w-2xl p-8 rounded-3xl glass-panel relative z-10 mx-4 my-8">
                    <h2 class="text-3xl font-bold mb-8 text-center"><span
                            class="neon-text text-transparent bg-clip-text bg-gradient-to-r from-pink-500 to-violet-500">Edit
                            Profile</span></h2>

                    <form action="auth_edit_profile.jsp" method="post" class="space-y-6">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label
                                    class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Email
                                    Address</label>
                                <input type="email" name="email" value="<%= email %>" class="w-full p-3 rounded-xl"
                                    required>
                            </div>
                            <div>
                                <label
                                    class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Mobile
                                    Number</label>
                                <input type="text" name="mobile" value="<%= mobile %>" class="w-full p-3 rounded-xl"
                                    required>
                            </div>
                            <div>
                                <label class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Date
                                    of Birth</label>
                                <input type="text" name="dob" value="<%= dob %>" class="w-full p-3 rounded-xl"
                                    placeholder="DD-MM-YYYY">
                            </div>
                            <div>
                                <label
                                    class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Gender</label>
                                <select name="gender" class="w-full p-3 rounded-xl">
                                    <option value="Male" <%="Male" .equalsIgnoreCase(gender) ? "selected" : "" %>>Male
                                    </option>
                                    <option value="Female" <%="Female" .equalsIgnoreCase(gender) ? "selected" : "" %>
                                        >Female</option>
                                    <option value="Other" <%="Other" .equalsIgnoreCase(gender) ? "selected" : "" %>
                                        >Other</option>
                                </select>
                            </div>
                            <div class="md:col-span-2">
                                <label
                                    class="block text-xs uppercase text-gray-500 font-bold mb-2 tracking-widest">Address</label>
                                <textarea name="address" rows="3"
                                    class="w-full p-3 rounded-xl"><%= address %></textarea>
                            </div>
                        </div>

                        <div class="flex gap-4 pt-4">
                            <button type="submit"
                                class="flex-1 bg-gradient-to-r from-pink-600 to-violet-600 hover:scale-[1.02] transition-transform py-3 rounded-xl font-bold shadow-lg shadow-pink-500/25">Save
                                Changes</button>
                            <a href="profile.jsp"
                                class="flex-1 text-center bg-white/5 hover:bg-white/10 py-3 rounded-xl font-bold transition-colors border border-white/10">Cancel</a>
                        </div>
                    </form>
                </div>

        </body>

        </html>