class BookModel {
  final int id;
  String title; // dibuat tidak final agar bisa diedit di Linimasa
  String overview;
  String publisher;
  String status; // Available / Not Available
  double voteAverage;
  String posterPath; // Bisa berupa URL atau assets

  BookModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.publisher,
    required this.status,
    required this.voteAverage,
    required this.posterPath,
  });
}