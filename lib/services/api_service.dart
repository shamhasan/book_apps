import 'dart:convert';

import 'package:book_management_gas_app/core/constant/app_constants.dart';
import 'package:dio/dio.dart';

abstract class ApiService {
  final dio = Dio(
    BaseOptions(baseUrl: AppConstants.baseUrl, contentType: 'application/json'),
  );

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameter,
  }) async {
    try {
      queryParameter ??= {};
      queryParameter['secret'] = AppConstants.secretKey;
      Response response = await dio.get(
        endpoint,
        queryParameters: queryParameter,
      );
      return jsonDecode(response.data.toString());
    } on DioException catch (e) {
      throw Exception("Connection Failed! ${e.message}");
    } catch (ex) {
      throw Exception("Format Exception ${ex.toString()}");
    }
  }

  Future<dynamic> post(String endpoint, {Map<String, dynamic>? data}) async {
    try {
      data ??= {};
      data['secret'] = AppConstants.secretKey;

      Response response = await dio.post(endpoint, data: data);
      return jsonDecode(response.data.toString());
    } on DioException catch (e) {
      throw Exception("Connection Failed! ${e.message}");
    } catch (ex) {
      throw Exception("Format Exception ${ex.toString()}");
    }
  }
}
