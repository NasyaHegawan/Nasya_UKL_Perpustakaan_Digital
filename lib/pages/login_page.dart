import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  bool isPasswordHidden = true;

  // Fungsi pop-up peringatan
  void showWarning(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1D),
        title: const Text(
          "Peringatan",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            child: const Text(
              "OK",
              style: TextStyle(color: Color(0xFF1664C0)),
            ),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  // Fungsi login
  void loginUser() {
    String email = emailController.text.trim();
    String pass = passController.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      showWarning("Silakan isi semua data terlebih dahulu.");
      return;
    }

    // Tidak pakai database — semua input dianggap benar
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: Stack(
      children: [
        // 🌌 Background
        Positioned.fill(
          child: Image.asset(
            "assets/splash_baground.png",
            fit: BoxFit.cover,
          ),
        ),

        // 🌓 Overlay biar elemen terlihat
        Container(color: Colors.black.withOpacity(0.35)),

        // FORM ADA DI BAWAH (BOTTOM)
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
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

                  // LOGO
                  Image.asset(
                    "assets/logo_skylib.png",
                    height: 150,
                  ),

                  const SizedBox(height: 4),


                  // EMAIL FIELD
                  TextField(
                    controller: emailController,
                    style: const TextStyle(color: Colors.black87),
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: const TextStyle(color: Color(0xFF1664C0)),
                      prefixIcon: const Icon(Icons.email, color: Color(0xFF1664C0)),
                      filled: true,
                      fillColor: const Color(0xFFF0F6FF), // tidak putih – biru muda
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xFF1664C0),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xFF1664C0),
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // PASSWORD FIELD
                  TextField(
                    controller: passController,
                    style: const TextStyle(color: Colors.black87),
                    obscureText: isPasswordHidden,
                    decoration: InputDecoration(
                      labelText: "Password",
                      labelStyle: const TextStyle(color: Color(0xFF1664C0)),
                      prefixIcon: const Icon(Icons.lock, color: Color(0xFF1664C0)),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: const Color(0xFF1664C0),
                        ),
                        onPressed: () {
                          setState(() => isPasswordHidden = !isPasswordHidden);
                        },
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF0F6FF),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xFF1664C0),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: Color(0xFF1664C0),
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // LOGIN BUTTON
                  GestureDetector(
                    onTap: loginUser,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF0D47A1),
                            Color(0xFF1976D2),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // REGISTER BUTTON
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/daftar');
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF1565C0),
                            Color(0xFF1E88E5),
                          ],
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

                  const SizedBox(height: 24),

                  // FOOTER
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      text: "Baca ",
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                      children: [
                        TextSpan(
                          text: "Syarat & Ketentuan",
                          style: TextStyle(
                            color: Color(0xFF1565C0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: " atau "),
                        TextSpan(
                          text: "Kebijakan Privasi",
                          style: TextStyle(
                            color: Color(0xFF1565C0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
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
