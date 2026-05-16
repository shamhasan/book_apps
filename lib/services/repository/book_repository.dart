import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/datasource/book_datasource.dart';
import 'package:dartz/dartz.dart';

class BookRepository {
  final BookDatasource source;
  BookRepository({required this.source});

  Future<Either<String, List<BookItem>>> getAllBooks() async {
    return source.getAllBooks();
  }

  Future<Either<String, List<String>>> getAllCategories() async {
    return source.getAllCategories();
  }

  Future<Either<String, List<BookItem>>> searchBooks(String keyword)async{
    return source.searchBooks(keyword);
  }

  Future<Either<String, BookItem>> createBook(BookItem book) async {
    return source.createBook(book);
  }

  Future<Either<String, bool>> updateBook(BookItem book) async {
    return source.updateBook(book);
  }

  Future<Either<String, bool>> deleteBook(int id) async {
    return source.deleteBook(id);
  }
}
