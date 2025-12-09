class TimelineModel {
  final int id;        // auto-increment id
  String content;      // isi status / aktivitas
  DateTime date;       // waktu posting

  TimelineModel({
    required this.id,
    required this.content,
    required this.date,
  });
}
