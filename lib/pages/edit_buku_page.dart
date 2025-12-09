import 'package:flutter/material.dart';
import '../models/book_model.dart';

class EditBukuPage extends StatefulWidget {
  final BookModel book;
  const EditBukuPage({super.key, required this.book});

  @override
  State<EditBukuPage> createState() => _EditBukuPageState();
}

class _EditBukuPageState extends State<EditBukuPage> {
  late TextEditingController title;
  late TextEditingController publisher;
  late TextEditingController overview;
  late TextEditingController poster;

  String status = "Available";

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.book.title);
    publisher = TextEditingController(text: widget.book.publisher);
    overview = TextEditingController(text: widget.book.overview);
    poster = TextEditingController(text: widget.book.posterPath);
    status = widget.book.status;
  }

  // ==========================
  // POPUP KONFIRMASI
  // ==========================
  void confirmSave() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          "Simpan Perubahan?",
          style: TextStyle(
            color: Color(0xFF0D47A1),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          "Apakah kamu yakin ingin menyimpan hasil edit?",
          style: TextStyle(color: Colors.black87),
        ),
        actions: [
          TextButton(
            child: const Text("Batal", style: TextStyle(color: Colors.black54)),
            onPressed: () => Navigator.pop(context),
          ),

          // Tombol simpan dengan gradient
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFF472B6),
                  Color(0xFFA855F7),
                  Color(0xFF60A5FA),
                ],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              child: const Text(
                "Ya, Simpan",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.pop(context);
                saveChanges();
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==========================
  // SIMPAN PERUBAHAN
  // ==========================
  void saveChanges() {
    setState(() {
      widget.book.title = title.text;
      widget.book.publisher = publisher.text;
      widget.book.overview = overview.text;
      widget.book.posterPath = poster.text;
      widget.book.status = status;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        title: const Text(
          "Edit Buku",
          style: TextStyle(color: Color(0xFF0D47A1)),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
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
                child: Text("Available", style: TextStyle(color: Color(0xFF0D47A1))),
              ),
              DropdownMenuItem(
                value: "Not Available",
                child: Text("Not Available", style: TextStyle(color: Color(0xFF0D47A1))),
              ),
            ],
            onChanged: (v) => status = v!,
          ),

          const SizedBox(height: 25),

          GestureDetector(
            onTap: confirmSave,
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
                  "Simpan Perubahan",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )
        ]),
      ),
    );
  }

  // ==========================
  // INPUT DECORATOR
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
  // INPUT FIELD WRAPPER
  // ==========================
  Widget _input(TextEditingController c, String label, {int maxLines = 1}) {
    return TextField(
      controller: c,
      maxLines: maxLines,
      decoration: _decoration(label),
      style: const TextStyle(color: Colors.black),
    );
  }
}
