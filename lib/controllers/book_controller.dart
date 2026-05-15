import 'package:book_management_gas_app/di/application_module.dart';
import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/repository/book_repository.dart';
import 'package:get/get.dart';

class BookController extends GetxController {
  final BookRepository repository = locator<BookRepository>();

  RxList books = <BookItem>[].obs;

  void init() {
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    final result = await repository.getAllBooks();
    result.fold((error) => print('Error fetching books: $error'), (books) {
      books.addAll(books);
      print('Fetched ${books.length} books');
    });
  }
}
