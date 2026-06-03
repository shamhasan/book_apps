import 'dart:developer';

import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
// import ApiService dan Model-mu

class GoogleBookDatasource extends ApiService {
  Future<Either<String, BookItem>> searchByIsbn(String isbn) async {
    final String apiKey = dotenv.env['API_KEY_GOOGLE_BOOKS'] ?? '';

    try {
      final response = await get(
        'https://www.googleapis.com/books/v1/volumes',
        queryParameter: {"q": "isbn:$isbn", "key": apiKey},
      );

      if (response != null && response['totalItems'] > 0) {
        final volumeInfo = response['items'][0]['volumeInfo'];
        return Right(BookItem.fromJsonGoogle(volumeInfo, isbn));
      } else {
        return const Left("Buku tidak ditemukan");
      }
    } catch (e) {
      // Error dari ApiService akan terlempar ke sini
      return Left(e.toString());
    }
  }

  Future<Either<String, List<BookItem>>> searchByKeyword(String keyword) async {
    final String apiKey = dotenv.env['API_KEY_GOOGLE_BOOKS'] ?? '';
    log(apiKey);
    if (apiKey.isEmpty) {
      log("GAWAT: API KEY KOSONG! Cek pubspec.yaml atau main.dart");
      return Left("API Key Kosong! Cek konfigurasi .env"); // Gunakan Left untuk error
    }
    final response = await get(
      'https://www.googleapis.com/books/v1/volumes',
      queryParameter: {"q": keyword, "key": apiKey, "maxResults": 1},
    );

    if (response != null && response['totalItems'] > 0) {
      List<dynamic> items = response['items'];
      List<BookItem> books = items.map((item) {
        return BookItem.fromJsonGoogle(item['volumeInfo'], "");
      }).toList();

      return Right(books);
    } else {
      return Left("Buku tidak ditemukan di database Google.");
    }
  }
}
