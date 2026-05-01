class BookItem {
  final int id;
  final String isbn;
  final String title;
  final String author;
  final String publish_year;
  final String page_count;
  final String thumbnail;
  final String status;
  final String borrower;
  final String borrowing_date;
  final String category;

  BookItem({
    required this.id,
    required this.isbn,
    required this.title,
    required this.author,
    required this.publish_year,
    required this.page_count,
    required this.thumbnail,
    required this.status,
    required this.borrower,
    required this.borrowing_date,
    required this.category,
  });

  factory BookItem.fromJson(Map<String, dynamic> json) {
    return BookItem(
      id: json['id'],
      isbn: json['isbn'],
      title: json['title'],
      author: json['author'],
      publish_year: json['publish_year'],
      page_count: json['page_count'],
      thumbnail: json['thumbnail'],
      status: json['status'],
      borrower: json['borrower'],
      borrowing_date: json['borrowing_date'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isbn': isbn,
      'title': title,
      'author': author,
      'publish_year': publish_year,
      'page_count': page_count,
      'thumbnail': thumbnail,
      'status': status,
      'borrower': borrower,
      'borrowing_date': borrowing_date,
      'category': category,
    };
  }
}

enum BookStatus { available, dipinjam, dibaca, wishlisht, hilang, selesai }
