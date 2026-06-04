import 'dart:convert';

import 'package:book_management_gas_app/core/constant/app_constants.dart';
import 'package:dio/dio.dart';

abstract class ApiService {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      contentType: 'application/json',
      followRedirects: true,
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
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
      return response.data;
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

      Response response = await dio.post(
        endpoint,
        data: data,
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status != null && status < 500;
          },
        ),
      );

      print("=====!!!!!!!!!!!!!!!!!!!!!=======");
      print(response.data.toString());
      print("=====!!!!!!!!!!!!!!!!!!!!!=======");
      

      if (response.statusCode == 302 || response.statusCode == 303) {
        String? redirectUrl = response.headers.value('location');

        if (redirectUrl != null) {
          Response finalResponse = await dio.get(redirectUrl);

          if (finalResponse.data is String) {
            return jsonDecode(finalResponse.data);
          }
          return finalResponse.data;
        }
      }

      if (response.data is String) {
        return jsonDecode(response.data);
      }

      return response.data;
    } on DioException catch (e) {
      throw Exception("Connection Failed! ${e.message}");
    } catch (ex) {
      throw Exception("Format Exception ${ex.toString()}");
    }
  }
}
