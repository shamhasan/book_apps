import 'package:book_management_gas_app/services/repository/book_repository.dart';
import 'package:book_management_gas_app/services/repository/google_book_repository.dart';
import 'package:get_it/get_it.dart';

void initRepositoryModule(GetIt locator) {
  locator.registerLazySingleton(() => BookRepository( source:locator.get()));
  locator.registerLazySingleton(() => GoogleBookRepository(source: locator.get()));
}
