import 'package:book_management_gas_app/services/datasource/book_datasource.dart';
import 'package:book_management_gas_app/services/datasource/google_book_datasource.dart';
import 'package:get_it/get_it.dart';

void initDatasourceModule(GetIt locator) {
  locator.registerLazySingleton(() => BookDatasource());
  locator.registerLazySingleton(() => GoogleBookDatasource());
}
