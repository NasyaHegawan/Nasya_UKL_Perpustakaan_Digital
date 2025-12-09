import 'package:flutter/material.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FAQ / Support"),
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            "Pertanyaan yang Sering Diajukan",
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 20),

          FaqItem(
            question: "Bagaimana cara meminjam buku?",
            answer:
                "Klik buku yang ingin dipinjam, lalu tekan tombol 'Pinjam Buku'.",
          ),
          FaqItem(
            question: "Saya tidak bisa meminjam buku, kenapa?",
            answer:
                "Jika status buku adalah 'Not Available', maka buku sedang dipinjam pengguna lain.",
          ),
          FaqItem(
            question: "Di mana saya melihat buku yang sudah saya pinjam?",
            answer:
                "Masuk ke halaman Profil, lalu lihat bagian Riwayat Pinjam.",
          ),
          FaqItem(
            question: "Bagaimana cara mengubah nama atau email saya?",
            answer:
                "Tekan tombol Edit Profil di halaman Profil untuk mengubah nama atau email.",
          ),
        ],
      ),
    );
  }
}

class FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const FaqItem({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1A1A1D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(question, style: const TextStyle(color: Colors.white)),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              answer,
              style: const TextStyle(color: Colors.white70),
            ),
          )
        ],
      ),
    );
  }
}
