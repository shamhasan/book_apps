import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/api_service.dart';
import 'package:dartz/dartz.dart';

class BookDatasource extends ApiService {
  Future<Either<String, List<BookItem>>> getAllBooks() async {
    try {
      final response = await get('');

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

  Future<Either<String, BookItem>> createBook(BookItem book) async {
    try {
      Map<String, dynamic> payload = book.toJson();
      payload["action"] = "create";
      final response = await post('', data: payload);
      if (response != null && response['status'] == 'success') {
        int newId = response['data']['id'];

        BookItem savedBook = BookItem(
          id: newId,
          isbn: book.isbn,
          title: book.title,
          author: book.author,
          publish_year: book.publish_year,
          page_count: book.page_count,
          thumbnail: book.thumbnail,
          status: book.status,
          borrower: book.borrower,
          borrowing_date: book.borrowing_date,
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
