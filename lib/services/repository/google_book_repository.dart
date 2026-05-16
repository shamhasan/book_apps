import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/datasource/google_book_datasource.dart';
import 'package:dartz/dartz.dart';

class GoogleBookRepository {
  final GoogleBookDatasource source;
  GoogleBookRepository({required this.source});

  Future<Either<String, BookItem>> searcByIsbn(String isbn) async {
    return source.searchByIsbn(isbn);
  }

  Future<Either<String, List<BookItem>>> searchByKeyword(String keyword) async {
    return source.searchByKeyword(keyword);
  }
}
