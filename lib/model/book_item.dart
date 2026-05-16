enum BookStatus { available, dipinjam, dibaca, wishlist, hilang, selesai }

class BookItem {
  final int? id; // Dibuat nullable (int?) karena buku baru belum punya ID
  final String isbn;
  final String title;
  final String author;
  final String publishYear; // Ubah ke camelCase
  final String pageCount; // Ubah ke camelCase
  final String thumbnail;
  final String status; // Tetap String, tapi nilainya diambil dari enum
  final String borrower;
  final String borrowingDate;
  final String category;

  BookItem({
    this.id, // Tidak perlu required
    required this.isbn,
    required this.title,
    required this.author,
    required this.publishYear,
    required this.pageCount,
    required this.thumbnail,
    required this.status,
    required this.borrower,
    required this.borrowingDate,
    required this.category,
  });

  factory BookItem.fromJson(Map<String, dynamic> json) {
    return BookItem(
      id: int.tryParse(json['id']?.toString() ?? ''), 
      isbn: json['isbn']?.toString() ?? '',
      title: json['judul']?.toString() ?? 'Tanpa Judul',
      author: json['pengarang']?.toString() ?? 'Tidak Diketahui',
      publishYear: json['tahun_terbit']?.toString() ?? '',
      pageCount: json['jumlah_halaman']?.toString() ?? '0',
      thumbnail: json['thumbnail']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Belum Dibaca', 
      borrower: json['peminjam']?.toString() ?? '',
      borrowingDate: json['tgl_pinjam']?.toString() ?? '',
      category: json['kategori']?.toString() ?? '',
    );
  }

  factory BookItem.fromJsonGoogle(
    Map<String, dynamic> volumeInfo,
    String isbn,
  ) {
    return BookItem(
      id: null, // Buku dari Google belum masuk ke database kita, jadi ID-nya null
      isbn: isbn,
      title: volumeInfo['title']?.toString() ?? 'Tanpa Judul',
      author:
          (volumeInfo['authors'] as List<dynamic>?)?.join(', ') ??
          'Tidak Diketahui',
      // Ambil 4 digit pertama untuk tahun (Google kadang merespons "2020-10-12")
      publishYear: volumeInfo['publishedDate']?.toString().length == 4
          ? volumeInfo['publishedDate'].toString()
          : volumeInfo['publishedDate']?.toString().substring(0, 4) ?? '',
      pageCount: volumeInfo['pageCount']?.toString() ?? '0',
      thumbnail: volumeInfo['imageLinks']?['thumbnail']?.toString() ?? '',
      status: BookStatus
          .wishlist
          .name, // Default status saat baru dicari dari Google
      borrower: '',
      borrowingDate: '',
      // Categories di Google bentuknya List
      category: (volumeInfo['categories'] as List<dynamic>?)?.join(', ') ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null)
        'id': id, // Hanya kirim ID jika tidak null (untuk operasi update)
      'isbn': isbn,
      'title': title,
      'author': author,
      'publish_year': publishYear, // Kembalikan ke snake_case untuk GAS
      'page_count': pageCount,
      'thumbnail': thumbnail,
      'status': status,
      'borrower': borrower,
      'borrowing_date': borrowingDate,
      'category': category,
    };
  }
}
