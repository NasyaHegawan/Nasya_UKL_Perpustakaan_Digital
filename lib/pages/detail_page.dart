import 'package:flutter/material.dart';
import 'package:ukl_perpustakaan/controllers/book_controller.dart';
import '../models/book_model.dart';

class DetailPage extends StatefulWidget {
  final BookModel book;

  const DetailPage({
    super.key,
    required this.book,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late BookModel book;

  @override
  void initState() {
    super.initState();
    book = widget.book;  // AMBIL DATA DARI CONSTRUCTOR
  }

  // ===========================
  // POPUP
  // ===========================
  void showMessage(String title, String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1F1F23),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(msg, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            child: const Text("OK", style: TextStyle(color: Color(0xFF60A5FA))),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  // ===========================
  // PINJAM BUKU
  // ===========================
  void borrowBook() {
    if (book.status == "Available") {
      if (!borrowedBooks.contains(book)) {
        borrowedBooks.add(book);
      }

      setState(() => book.status = "Not Available");

      showMessage(
        "Berhasil",
        "Buku berhasil dipinjam. Cek Riwayat Pinjam di halaman Profil.",
      );

      recentlyAccessed.remove(book);
      recentlyAccessed.insert(0, book);
    } else {
      showMessage(
        "Tidak Tersedia",
        "Maaf, buku ini sedang tidak tersedia untuk dipinjam.",
      );
    }
  }

  // ===========================
  // BERIKAN RATING
  // ===========================
  void giveRating() {
    double rating = (book.voteAverage / 2).roundToDouble();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1F1F23),
        title: const Text("Berikan Rating", style: TextStyle(color: Colors.white)),
        content: StatefulBuilder(
          builder: (context, setStateDialog) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  rating.toStringAsFixed(1),
                  style: const TextStyle(color: Colors.white, fontSize: 22),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    return IconButton(
                      icon: Icon(
                        Icons.star,
                        color: (i < rating) ? Colors.amber : Colors.white24,
                        size: 35,
                      ),
                      onPressed: () {
                        setStateDialog(() => rating = (i + 1).toDouble());
                      },
                    );
                  }),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            child: const Text("Batal", style: TextStyle(color: Colors.white54)),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Simpan", style: TextStyle(color: Color(0xFF60A5FA))),
            onPressed: () {
              setState(() {
                book.voteAverage = rating * 2;
              });
              Navigator.pop(context);

              showMessage("Berhasil", "Rating Anda berhasil disimpan.");
            },
          ),
        ],
      ),
    );
  }

  // ===========================
  // UI HALAMAN DETAIL
  // ===========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F12),
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // COVER
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                book.posterPath,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // JUDUL
            Text(
              book.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Publisher: ${book.publisher}",
              style: const TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 10),

            // RATING
            Row(
              children: [
                ...List.generate(5, (i) {
                  return Icon(
                    Icons.star,
                    color: i < (book.voteAverage / 2).round()
                        ? Colors.amber
                        : Colors.white24,
                    size: 26,
                  );
                }),
                const SizedBox(width: 10),
                Text(
                  (book.voteAverage / 2).toStringAsFixed(1),
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // SINOPSIS
            const Text(
              "Sinopsis",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.overview,
              style: const TextStyle(color: Colors.white70, height: 1.5),
            ),

            const SizedBox(height: 20),

            // STATUS
            Row(
              children: [
                const Text(
                  "Status: ",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                Text(
                  book.status,
                  style: TextStyle(
                    fontSize: 18,
                    color: book.status == "Available"
                        ? Colors.greenAccent
                        : Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),

            const SizedBox(height: 30),

            // BUTTON ULASAN
            GestureDetector(
              onTap: giveRating,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFA855F7), Color(0xFF60A5FA)],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Berikan Rating",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // BUTTON PINJAM
            GestureDetector(
              onTap: borrowBook,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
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
                    "Pinjam Buku",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
