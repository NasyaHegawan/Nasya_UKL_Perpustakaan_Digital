import 'package:flutter/material.dart';
import '../controllers/book_controller.dart';
import '../models/book_model.dart';
import 'tambah_buku_page.dart';
import 'edit_buku_page.dart';
import 'detail_page.dart';

class LinimasaPage extends StatefulWidget {
  const LinimasaPage({super.key});

  @override
  State<LinimasaPage> createState() => _LinimasaPageState();
}

class _LinimasaPageState extends State<LinimasaPage> {
  TextEditingController searchCtrl = TextEditingController();

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Buku?"),
        content: const Text("Yakin ingin menghapus buku ini?"),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
            onPressed: () {
              bookList.removeWhere((b) => b.id == id);
              setState(() {});
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<BookModel> list = searchCtrl.text.isEmpty
        ? bookList
        : bookList
              .where(
                (b) => b.title.toLowerCase().contains(
                  searchCtrl.text.toLowerCase(),
                ),
              )
              .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF003366),
        elevation: 3,
        shadowColor: Colors.black26,
        title: const Text(
          "Linimasa",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TambahBukuPage()),
              ).then((_) => setState(() {}));
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // SEARCH
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
  controller: searchCtrl,
  style: const TextStyle(
    color: Colors.black,        // ← teks terlihat saat mengetik
    fontSize: 16,
  ),
  onChanged: (_) => setState(() {}),
  decoration: InputDecoration(
    hintText: "Cari buku...",
    hintStyle: TextStyle(color: Colors.grey.shade500),
    prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
    border: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(vertical: 16),
  ),
),

            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final item = list[i];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailPage(book: item)),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                      border: Border.all(color: Colors.blue.shade100),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // COVER BUKU
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.posterPath,
                            width: 75,
                            height: 105,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 75,
                              height: 105,
                              color: Colors.blue.shade100,
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // INFO
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  color: const Color.fromARGB(255, 2, 51, 165),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.publisher,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // ⭐ RATING
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    size: 20,
                                    color: Colors.amber.shade700,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    item.voteAverage.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              // BUTTONS
                              Row(
                                children: [
                                  // EDIT
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade700,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                EditBukuPage(book: item),
                                          ),
                                        ).then((_) => setState(() {}));
                                      },
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 14,
                                        ),
                                        child: Text(
                                          "EDIT",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  // HAPUS
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade600,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () => confirmDelete(item.id),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 14,
                                        ),
                                        child: Text(
                                          "HAPUS",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
