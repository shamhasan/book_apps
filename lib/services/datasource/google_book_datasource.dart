
import 'package:book_management_gas_app/services/api_service.dart';
import 'package:dio/dio.dart';

class GoogleBookDatasource extends ApiService {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://www.googleapis.com/books/v1/volumes',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
}