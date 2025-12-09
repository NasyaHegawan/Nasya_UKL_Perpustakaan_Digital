import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.email,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameC;
  late TextEditingController emailC;

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.name);
    emailC = TextEditingController(text: widget.email);
  }

  // 🔥 POPUP KONFIRMASI SEBELUM MENYIMPAN
  Future<bool> showConfirmDialog() async {
    return await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A1A1D),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

          title: const Text(
            "Konfirmasi",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),

          content: const Text(
            "Apakah kamu yakin ingin menyimpan perubahan?",
            style: TextStyle(color: Colors.white70),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("Batal", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF003A75),
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("Ya", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // 🔥 VALIDASI + KONFIRMASI + SIMPAN
  void save() async {
    if (nameC.text.isEmpty || emailC.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          backgroundColor: Color(0xFF1A1A1D),
          title: Text("Peringatan", style: TextStyle(color: Colors.white)),
          content: Text(
            "Nama dan email tidak boleh kosong.",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
      return;
    }

    // munculkan dialog "Yakin ingin menyimpan?"
    bool confirm = await showConfirmDialog();
    if (!confirm) return;

    // kalau YA → simpan
    Navigator.pop(context, {
      "name": nameC.text,
      "email": emailC.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profil")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameC,
              decoration: _decoration("Nama"),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: emailC,
              decoration: _decoration("Email"),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),

            GestureDetector(
              onTap: save,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFA855F7),
                      Color(0xFF60A5FA),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Simpan",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1A1A1D),
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white54),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
