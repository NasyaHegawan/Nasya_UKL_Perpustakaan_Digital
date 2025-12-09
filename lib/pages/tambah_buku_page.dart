import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../controllers/book_controller.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final TextEditingController title = TextEditingController();
  final TextEditingController publisher = TextEditingController();
  final TextEditingController overview = TextEditingController();
  final TextEditingController poster = TextEditingController();

  String status = "Available";

  // ==========================
  // POPUP VALIDASI (SAMA TEMA EDIT BUKU)
  // ==========================
  void showWarning() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          "Peringatan",
          style: TextStyle(
            color: Color(0xFF0D47A1),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          "Semua data wajib diisi.",
          style: TextStyle(color: Colors.black87, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "OK",
              style: TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================
  // SIMPAN BUKU
  // ==========================
  void addBook() {
    if (title.text.isEmpty ||
        publisher.text.isEmpty ||
        overview.text.isEmpty ||
        poster.text.isEmpty) {
      showWarning();
      return;
    }

    bookList.add(
      BookModel(
        id: bookList.length + 1,
        title: title.text,
        overview: overview.text,
        publisher: publisher.text,
        status: status,
        voteAverage: 0,
        posterPath: poster.text,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),

      appBar: AppBar(
        title: const Text(
          "Tambah Buku",
          style: TextStyle(color: Color(0xFF0D47A1)),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input(title, "Judul Buku"),
            const SizedBox(height: 15),

            _input(publisher, "Publisher"),
            const SizedBox(height: 15),

            _input(overview, "Deskripsi / Overview", maxLines: 5),
            const SizedBox(height: 15),

            _input(poster, "Poster Image URL"),
            const SizedBox(height: 15),

            DropdownButtonFormField(
              value: status,
              dropdownColor: Colors.white,
              decoration: _decoration("Status"),
              items: const [
                DropdownMenuItem(
                  value: "Available",
                  child: Text("Available",
                      style: TextStyle(color: Color(0xFF0D47A1))),
                ),
                DropdownMenuItem(
                  value: "Not Available",
                  child: Text("Not Available",
                      style: TextStyle(color: Color(0xFF0D47A1))),
                ),
              ],
              onChanged: (v) => status = v!,
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onTap: addBook,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFF472B6),
                      Color(0xFFA855F7),
                      Color(0xFF60A5FA),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Tambah Buku",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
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

  // ==========================
  // DECORATION INPUT
  // ==========================
  InputDecoration _decoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: Color(0xFF0D47A1),
        fontWeight: FontWeight.w600,
      ),
      filled: true,
      fillColor: Colors.white,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF0D47A1), width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF0D47A1), width: 1.5),
      ),
    );
  }

  // ==========================
  // WIDGET INPUT FIELD
  // ==========================
  Widget _input(TextEditingController c, String label,
      {int maxLines = 1}) {
    return TextField(
      controller: c,
      maxLines: maxLines,
      decoration: _decoration(label),
      style: const TextStyle(color: Colors.black),
    );
  }
}
