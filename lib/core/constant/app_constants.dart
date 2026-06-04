import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  static Map<Color, String> bookStatus= {
    Colors.green: 'Selesai dibaca',
    Colors.orange: 'Sedang dibaca',
    Colors.blue: 'Belum dibaca',
    Colors.yellow: 'Dipinjam',
    Colors.red: 'Hilang',
    Colors.purpleAccent: 'Wishlist',
  };

  static String get baseUrl  => dotenv.env['BASE_URL'] ?? '';
  static String get secretKey => dotenv.env['SECRET_KEY'] ?? '';
}
