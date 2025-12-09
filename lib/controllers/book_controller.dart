import '../models/book_model.dart';

// =====================================================
//  DATA BUKU DUMMY UTAMA
// =====================================================

List<BookModel> bookList = [
  BookModel(
    id: 1,
    title: "3726 MDPL",
    overview:
        "3726 mdpl menceritakan tentang kisah perjalanan asmara mahasiswa fakultas kehutanan yang bernama Rangga Raja dan Andini Hangura.",
    publisher: "Nurwina Sari",
    status: "Available",
    voteAverage: 5.0,
    posterPath:
        "assets/3726.png",
  ),
  BookModel(
    id: 2,
    title: "0 MDPL",
    overview:
        "Kelanjutan kisah Rangga setelah kejadian di 3726 MDPL, kini ia berada di 0 MDPL untuk mencari ketenangan dan bangkit dari kenangan masa lalu.",
    publisher: "Nurwina Sari",
    status: "Available",
    voteAverage: 4.5,
    posterPath:
        "assets/0mdpl.png",
  ),
  BookModel(
    id: 3,
    title: "Pulang",
    overview:
        "Perjalanan Bujang, anak yatim piatu yang menjadi Si Babi Hutan, bertransformasi menjadi pemimpin kejahatan (shadow economy) yang kuat, lalu mengalami pengkhianatan dan harus bangkit kembali sambil mencari makna pulang yang sesungguhnya.",
    publisher: "Tere Liye",
    status: "Not Available",
    voteAverage: 4.2,
    posterPath:
        "assets/pulang.png",
  ),  
  BookModel(
    id: 4,
    title: "Pulang-Pergi",
    overview:
        "Kisah lanjutan petualangan Bujang (si 'Babi Hutan') yang kini terjebak dalam perang kekuasaan mafia Rusia (Bratva), melibatkan aksi, pelarian lintas negara, pengkhianatan, dan perburuan oleh pembunuh bayaran setelah Natascha merebut kekuasaan.",
    publisher: "Tere Liye",
    status: "Available",
    voteAverage: 4.8,
    posterPath:
        "assets/pulangpergi.png",
  ),  
  BookModel(
    id: 5,
    title: "Journey to the Stranger Village",
    overview:
        "A fantasy romance novel where a curse forces witches (Elspeth and sisters) to marry before using magic, leading them to a charming village (Thistlegrove) where they encounter a warlock and his arrogant friend Draven Darkstone.",
    publisher: "Jenny Hermian",
    status: "Available",
    voteAverage: 4.6,
    posterPath:
        "assets/jh.png",
  ),
  BookModel(
    id: 6,
    title: "Cantik Itu Luka",
    overview:
        "Dewi Ayu dan keluarganya, menggambarkan sejarah Indonesia (kolonial hingga pasca-kemerdekaan) melalui metafora kecantikan yang dianggap kutukan dan membawa tragedi, kekerasan, serta luka historis.",
    publisher: "Eka Kurniawan",
    status: "Not Available",
    voteAverage: 4.3,
    posterPath:
        "assets/cantik.png",
  ),
  BookModel(
    id: 7,
    title: "Laut Bercerita",
    overview:
        "hilangnya aktivis mahasiswa di masa Orde Baru, kisah persahabatan dan cinta di tengah ancaman kekerasan, serta perjuangan keluarga yang mencari kejelasan nasib orang yang mereka cintai, menggambarkan tragedi penculikan dan penyiksaan yang dialami aktivis seperti Biru Laut, serta duka mendalam keluarga yang ditinggalkan.",
    publisher: "Leila S. Chudori",
    status: "Available",
    voteAverage: 4.7,
    posterPath:
        "assets/laut.png",
  ),
  BookModel(
    id: 8,
    title: "Untukmu, Anak Bungsu: Si Ahli Memendam Luka",
    overview:
        "menggambarkan keresahan anak bungsu yang sering dianggap dimanja, padahal menyimpan luka, harapan, cita-cita, dan tekanan untuk mewujudkan mimpi keluarga, seringkali tanpa suara.",
    publisher: "Hanin Dhiya",
    status: "Available",
    voteAverage: 4.9,
    posterPath:
        "assets/untukmu.png",
  ),
  BookModel(
    id: 9,
    title: "Tenggelamnya Kapal Van der Wijck",
    overview:
        "engenai kapal ini diangkat menjadi film layar lebar. Namun, rupanya Kapal Van der Wijck sebenarnya bukanlah fiksi. Kapal milik maskapai Belanda nyata ada dan pernah berlayar di perairan Hindia Belanda.",
    publisher: "Abdul Malik Karim Amrullah",
    status: "Not Available",
    voteAverage: 4.4,
    posterPath:
        "assets/vander.png",
  ),
  BookModel(
    id: 10,
    title: "Dilan: Dia adalah Dilanku tahun 1990",
    overview:
        "The concluding chapter of Elspeth's transformative journey, where she overcomes the last obstacles of her curse, solidifies her relationships with Lucien and Draven, and finds her place in the magical world of Thistlegrove.",
    publisher: "Pidi Baiq",
    status: "Available",
    voteAverage: 4.8,
    posterPath:
        "assets/dilan.png",
  ),
];

// =====================================================
//  TERAKHIR DIAKSES → DIPAKAI HOME PAGE & PROFILE PAGE
// =====================================================

List<BookModel> recentlyAccessed = [];

// =====================================================
//  RIWAYAT PINJAM → AKAN DIISI DI DETAIL PAGE
// =====================================================

List<BookModel> borrowedBooks = [];

List<BookModel> recommendedBooks = [
  bookList[0],
  bookList[2],
  bookList[4],
  bookList[6],
  bookList[8],
];

List<BookModel> popularBooks = [
  bookList[1],
  bookList[3],
  bookList[5],
  bookList[7],
  bookList[9],
];


