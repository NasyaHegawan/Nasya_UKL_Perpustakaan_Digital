import 'package:flutter/material.dart';

class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();
  final TextEditingController passConfirm = TextEditingController();

  bool hidePass = true;
  bool hidePassConfirm = true;
  bool isAgree = false;

  // ===============================
  // POPUP WARNING
  // ===============================
  void showWarning(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1D),
        title: const Text(
          "Peringatan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Text(msg, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            child: const Text("OK", style: TextStyle(color: Color(0xFF1664C0))),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  // ===============================
  // VALIDASI DAFTAR
  // ===============================
  void register() {
    String e = email.text.trim();
    String p = pass.text.trim();
    String pc = passConfirm.text.trim();

    if (e.isEmpty || p.isEmpty || pc.isEmpty) {
      showWarning("Semua data wajib diisi.");
      return;
    }
    if (p != pc) {
      showWarning("Password dan konfirmasi password tidak sama.");
      return;
    }
    if (!isAgree) {
      showWarning("Anda harus menyetujui Syarat & Ketentuan.");
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1D),
        title: const Text(
          "Berhasil",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Akun berhasil didaftarkan!",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            child: const Text("OK", style: TextStyle(color: Color(0xFF60A5FA))),
            onPressed: () {
              Navigator.pop(context); // tutup pop-up
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
        ],
      ),
    );
  }

  // ===============================
  // UI PAGE
  // ===============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background sama login
          Positioned.fill(
            child: Image.asset("assets/splash_baground.png", fit: BoxFit.cover),
          ),

          // Overlay gelap
          Container(color: Colors.black.withOpacity(0.35)),

          // TOMBOL BACK DI POJOK KIRI ATAS
          Positioned(
            top: 42,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: Color(0xFF1664C0)),
              ),
            ),
          ),

          // BOTTOM SHEET PUTIH
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),

              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Daftar Akun",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1664C0),
                      ),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      "Buat akun baru untuk Sky Library",
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),

                    const SizedBox(height: 24),

                    // Email
                    TextField(
                      controller: email,
                      style: const TextStyle(color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: "Email",
                        labelStyle: const TextStyle(color: Color(0xFF1664C0)),
                        prefixIcon: const Icon(
                          Icons.email,
                          color: Color(0xFF1664C0),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF0F6FF),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Password
                    TextField(
                      controller: pass,
                      obscureText: hidePass,
                      style: const TextStyle(color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: "Password",
                        labelStyle: const TextStyle(color: Color(0xFF1664C0)),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color(0xFF1664C0),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePass ? Icons.visibility_off : Icons.visibility,
                            color: const Color(0xFF1664C0),
                          ),
                          onPressed: () => setState(() => hidePass = !hidePass),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF0F6FF),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Confirm Password
                    TextField(
                      controller: passConfirm,
                      obscureText: hidePassConfirm,
                      style: const TextStyle(color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: "Konfirmasi Password",
                        labelStyle: const TextStyle(color: Color(0xFF1664C0)),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color(0xFF1664C0),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassConfirm
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFF1664C0),
                          ),
                          onPressed: () => setState(
                            () => hidePassConfirm = !hidePassConfirm,
                          ),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF0F6FF),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // CHECKBOX FIX — OUTLINE SEBELUM DICENTANG
                    Row(
                      children: [
                        Checkbox(
                          value: isAgree,
                          activeColor: const Color(0xFF1664C0),
                          checkColor: Colors.white,
                          side: const BorderSide(
                            color: Color(0xFF1664C0),
                            width: 2,
                          ),
                          onChanged: (v) =>
                              setState(() => isAgree = v ?? false),
                        ),
                        Expanded(
                          child: Text(
                            "Dengan mendaftar, saya menyetujui Syarat & Ketentuan serta Kebijakan Privasi.",
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    GestureDetector(
                      onTap: register,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            "Daftar",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
