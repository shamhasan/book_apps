import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class BookDatasource extends ApiService {
  final String baseUrl = dotenv.env['BASE_URL'] ?? '';
  final String secretKey = dotenv.env['SECRET_KEY'] ?? '';

  Future<Either<String, List<BookItem>>> getAllBooks() async {
    try {
      final response = await get(baseUrl);
      if (response != null && response['status'] == 'success') {
        List<dynamic> data = response['data'];
        List<BookItem> books = data
            .map((book) => BookItem.fromJson(book))
            .toList();
        return Right(books);
      } else {
        return Left(response['message'] ?? "Gagal mengambil data");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<String>>> getAllCategories() async {
    try {
      final response = await get(baseUrl);
      if (response != null && response['status'] == 'success') {
        List<dynamic> data = response['data'];
        Set<String> uniqueCategories = {};

        for (var item in data) {
          String category =
              item['kategori']?.toString() ??
              item['Kategori']?.toString() ??
              '';
          if (category.trim().isNotEmpty) {
            uniqueCategories.add(category.trim());
          }
        }
        return Right(uniqueCategories.toList());
      } else {
        return Left(response?['message'] ?? "Failed to fetch the categories");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<BookItem>>> searchBooks(String keyword) async {
    try {
      if (keyword.trim().isEmpty) {
        return const Right([]);
      }

      final result = await getAllBooks();

      return result.map((allBooks) {
        final keywordLower = keyword.toLowerCase();
        final filteredBooks = allBooks.where((book) {
          final titleMatch = book.title.toLowerCase().contains(keywordLower);
          final authorMatch = book.author.toLowerCase().contains(keywordLower);

          return titleMatch || authorMatch;
        }).toList();

        return filteredBooks;
      });
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, BookItem>> createBook(BookItem book) async {
    if (book.title.trim().isEmpty || book.author.trim().isEmpty) {
      return const Left("Lengkapi data judul dan penulis terlebih dahulu");
    }
    try {
      Map<String, dynamic> payload = book.toJson();
      payload["action"] = "create";
      final response = await post('', data: payload);
      if (response != null && response['status'] == 'success') {
        int newId = int.tryParse(response['data']['id'].toString()) ?? 0;
        BookItem savedBook = BookItem(
          id: newId,
          isbn: book.isbn,
          title: book.title,
          author: book.author,
          publishYear: book.publishYear,
          pageCount: book.pageCount,
          thumbnail: book.thumbnail,
          status: book.status,
          borrower: book.borrower,
          borrowingDate: book.borrowingDate,
          category: book.category,
        );
        return Right(savedBook);
      } else {
        return Left(response['message'] ?? "Gagal menambahkan buku");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, bool>> updateBook(BookItem book) async {
    try {
      Map<String, dynamic> payload = book.toJson();
      payload["action"] = "update";

      final response = await post('', data: payload);

      if (response != null && response['status'] == 'success') {
        return Right(true);
      } else {
        return Left(response['message'] ?? "Gagal memperbarui buku");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, bool>> deleteBook(int id) async {
    try {
      Map<String, dynamic> payload = {"id": id, "action": "delete"};

      final response = await post('', data: payload);

      if (response != null && response['status'] == 'success') {
        return Right(true);
      } else {
        return Left(response['message'] ?? "Gagal menghapus buku");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
