import 'package:flutter/material.dart';
import 'package:ukl_perpustakaan/controllers/book_controller.dart';
import '../models/book_model.dart';
import 'edit_profile_page.dart';
import 'faq_page.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = "User Sky Library";
  String userEmail = "user@email.com";

  Future<bool> showConfirmDialog(String title, String message) async {
  return await showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: const Color(0xFF1A1A1D), // 🔥 DARK MODE
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,          // 🔥 Teks putih
          ),
        ),

        content: Text(
          message,
          style: const TextStyle(color: Colors.white70), // 🔥 Abu2 terang
        ),

        actions: [
          TextButton(
            child: const Text(
              "Batal",
              style: TextStyle(color: Colors.grey),
            ),
            onPressed: () => Navigator.pop(ctx, false),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF003A75), // biru dark kamu
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text("Ya", style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),

            // ===============================
            // FOTO PROFIL
            // ===============================
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Color(0xFF082567),
                child: CircleAvatar(
                  radius: 57,
                  backgroundImage: const AssetImage("assets/nasya.png"),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ===============================
            // NAMA
            // ===============================
            Text(
              userName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF082567),
              ),
            ),

            const SizedBox(height: 5),

            // ===============================
            // EMAIL
            // ===============================
            Text(
              userEmail,
              style: const TextStyle(color: Colors.black54, fontSize: 15),
            ),

            const SizedBox(height: 15),

            // ===============================
            // EDIT PROFILE BUTTON
            // ===============================
            GestureDetector(
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        EditProfilePage(name: userName, email: userEmail),
                  ),
                );

                if (result != null) {
                  setState(() {
                    userName = result['name'];
                    userEmail = result['email'];
                  });
                }
              },

              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF003A75), Color(0xFF001F4D)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Edit Profile",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ===============================
            // BIG CONTAINER BACKGROUND
            // ===============================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(40),
                ),
                image: const DecorationImage(
                  image: AssetImage("assets/bagroundmono.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  const Text(
                    "Riwayat Pinjam",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    height: 210,
                    child: borrowedBooks.isEmpty
                        ? const Center(
                            child: Text(
                              "Belum ada buku yang dipinjam.",
                              style: TextStyle(color: Colors.white70),
                            ),
                          )
                        : ListView(
                            scrollDirection: Axis.horizontal,
                            children: borrowedBooks.map((b) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/detail',
                                    arguments: b,
                                  );
                                },
                                child: Container(
                                  width: 140,
                                  margin: const EdgeInsets.only(right: 12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(12),
                                          topRight: Radius.circular(12),
                                        ),
                                        child: Image.network(
                                          b.posterPath,
                                          height: 150,
                                          width: 140,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Text(
                                          b.title,
                                          maxLines: 2,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                  ),

                  const SizedBox(height: 30),

                  // ===============================
                  // SUPPORT BUTTON
                  // ===============================
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FaqPage()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF003A75), Color(0xFF001F4D)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.support_agent, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            "Support",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ===============================
                  // LOGOUT BUTTON
                  // ===============================
                  GestureDetector(
                    onTap: () async {
                      bool confirm = await showConfirmDialog(
                        "Konfirmasi Logout",
                        "Apakah kamu yakin ingin logout dari akun ini?",
                      );

                      if (confirm) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      }
                    },

                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB30000), Color(0xFF8A0000)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.logout, color: Colors.white),
                          SizedBox(width: 10),
                          Text(
                            "Log Out",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
