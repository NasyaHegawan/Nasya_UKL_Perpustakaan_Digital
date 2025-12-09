import '../models/timeline_model.dart';

/// LIST UTAMA TIMELINE (CRUD)
List<TimelineModel> timelineList = [
  TimelineModel(
    id: 1,
    content: "Membaca 3726 MDPL Chapter 1",
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  TimelineModel(
    id: 2,
    content: "Menambah buku baru di wishlist",
    date: DateTime.now().subtract(const Duration(days: 2)),
  ),
];

/// UNTUK MEMBERIKAN ID UNIK BERIKUTNYA
int _timelineIdCounter = 3;

/// =========================================================
/// ADD TIMELINE
/// =========================================================
void addTimeline(String content) {
  timelineList.insert(
    0,
    TimelineModel(
      id: _timelineIdCounter++,
      content: content,
      date: DateTime.now(),
    ),
  );
}

/// =========================================================
/// EDIT TIMELINE
/// =========================================================
void editTimeline(int id, String newContent) {
  final index = timelineList.indexWhere((item) => item.id == id);
  if (index != -1) {
    timelineList[index].content = newContent;
    timelineList[index].date = DateTime.now(); // update waktu
  }
}

/// =========================================================
/// DELETE TIMELINE
/// =========================================================
void deleteTimeline(int id) {
  timelineList.removeWhere((item) => item.id == id);
}

/// =========================================================
/// CARI TIMELINE BERDASARKAN TEKS
/// =========================================================
List<TimelineModel> searchTimeline(String query) {
  return timelineList
      .where((item) => item.content.toLowerCase().contains(query.toLowerCase()))
      .toList();
}

/// =========================================================
/// SORTING (Kalau ingin list selalu terbaru di atas)
/// =========================================================
void sortTimeline() {
  timelineList.sort((a, b) => b.date.compareTo(a.date));
}
