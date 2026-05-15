import 'package:book_management_gas_app/di/datasource_module.dart';
import 'package:book_management_gas_app/di/repository_module.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

Future<void> init()async{
 initDatasourceModule(locator);
 initRepositoryModule(locator);
}