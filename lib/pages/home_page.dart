import 'package:flutter/material.dart';
import '../controllers/book_controller.dart';
import '../models/book_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();

  // FIX: Harus pakai List.from biar tidak reference ke list asli
  List<BookModel> searchResult = List.from(bookList);

  int carouselIndex = 0;

  @override
  void initState() {
    super.initState();

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) return false;

      setState(() {
        carouselIndex = (carouselIndex + 1) % carouselImages.length;
      });

      return true;
    });
  }

  // ====================================
  // FIXED SEARCH FUNCTION
  // ====================================
  void searchBook(String query) {
    setState(() {
      if (query.isEmpty) {
        searchResult = List.from(bookList);
      } else {
        searchResult = bookList
            .where((book) =>
                book.title.toLowerCase().contains(query.toLowerCase()) ||
                book.publisher.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void openDetail(BookModel book) {
    recentlyAccessed.remove(book);
    recentlyAccessed.insert(0, book);

    Navigator.pushNamed(context, '/detail', arguments: book);
  }

  List<String> carouselImages = [
    "assets/banner1.png",
    "assets/banner2.png",
    "assets/banner3.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF4F7FC),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =====================
              // SEARCH BAR
              // =====================
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border:
                      Border.all(color: const Color(0xFF0D47A1), width: 2),
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: searchBook,
                  style: const TextStyle(
                    color: Color(0xFF0D47A1),
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Color(0xFF0D47A1)),
                    hintText: "Telusuri koleksi di Sky Library",
                    hintStyle: TextStyle(
                      color: Color(0xFF0D47A1),
                      fontWeight: FontWeight.w500,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =============================
              // FIX: TAMPILKAN SEARCH RESULT
              // =============================
              if (searchController.text.isNotEmpty) ...[
                const Text(
                  "Hasil Pencarian",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                const SizedBox(height: 12),

                if (searchResult.isEmpty)
                  const Text("Tidak ada hasil",
                      style: TextStyle(color: Colors.black54))

                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: searchResult.length,
                    itemBuilder: (context, index) {
                      final b = searchResult[index];
                      return GestureDetector(
                        onTap: () => openDetail(b),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFF0D47A1),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  b.posterPath,
                                  width: 70,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      b.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0D47A1),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      b.publisher,
                                      style: const TextStyle(
                                        color: Colors.black87,
                                      ),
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

                const SizedBox(height: 30),
              ],

              // =====================
              // CAROUSEL (tetap)
              // =====================
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  children: [
                    SizedBox(
                      height: 210,
                      width: double.infinity,
                      child: Image.asset(
                        carouselImages[carouselIndex],
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          carouselImages.length,
                          (i) => AnimatedContainer(
                            duration:
                                const Duration(milliseconds: 300),
                            margin:
                                const EdgeInsets.symmetric(horizontal: 3),
                            width: carouselIndex == i ? 10 : 6,
                            height: carouselIndex == i ? 10 : 6,
                            decoration: BoxDecoration(
                              color: carouselIndex == i
                                  ? Colors.white
                                  : Colors.white54,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // =====================
              // TERAKHIR DIAKSES
              // =====================
              const Text(
                "Terakhir diakses",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 150,
                child: recentlyAccessed.isEmpty
                    ? const Center(
                        child: Text(
                          "Belum ada data",
                          style: TextStyle(color: Colors.black45),
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recentlyAccessed.length,
                        itemBuilder: (context, index) {
                          final b = recentlyAccessed[index];

                          return GestureDetector(
                            onTap: () => openDetail(b),
                            child: Container(
                              width: 260,
                              margin:
                                  const EdgeInsets.only(right: 14),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFF0D47A1),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(12),
                                    child: Image.network(
                                      b.posterPath,
                                      width: 80,
                                      height: 110,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          b.title,
                                          maxLines: 1,
                                          overflow:
                                              TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            color: Color(0xFF0D47A1),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          b.overview,
                                          maxLines: 3,
                                          overflow:
                                              TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black87,
                                          ),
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

              const SizedBox(height: 26),

              // =====================
              // REKOMENDASI (tetap)
              // =====================
              const Text(
                "Rekomendasi",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1)),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: recommendedBooks.length,
                  itemBuilder: (context, index) {
                    final b = recommendedBooks[index];

                    return GestureDetector(
                      onTap: () => openDetail(b),
                      child: Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFF0D47A1),
                            width: 2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.network(
                            b.posterPath,
                            width: 180,
                            height: 260,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 26),

              // =====================
              // POPULER (tetap)
              // =====================
              const Text(
                "Populer",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 390,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: popularBooks.length,
                  itemBuilder: (context, index) {
                    final b = popularBooks[index];

                    return GestureDetector(
                      onTap: () => openDetail(b),
                      child: Container(
                        width: 220,
                        margin: const EdgeInsets.only(right: 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: const Color(0xFF0D47A1),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(14),
                              child: Image.network(
                                b.posterPath,
                                height: 220,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              b.title,
                              maxLines: 1,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF0D47A1),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              b.overview,
                              maxLines: 2,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              b.publisher,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Available",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  b.voteAverage.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
