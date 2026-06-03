import 'dart:developer';

import 'package:book_management_gas_app/core/constant/app_constants.dart';
import 'package:book_management_gas_app/di/application_module.dart';
import 'package:book_management_gas_app/services/repository/book_repository.dart';
import 'package:book_management_gas_app/services/repository/google_book_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBookController extends GetxController {
  final BookRepository bookRepository = locator<BookRepository>();
  final GoogleBookRepository googleBookRepository =
      locator<GoogleBookRepository>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController publishedYearController = TextEditingController();
  final TextEditingController pageCountController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();

  Rx imageUrl = "".obs;

  Rx statusController = AppConstants.bookStatus.values.first.obs;

  RxList suggestedCategories = <String>[
    'Fiksi',
    'Non-Fiksi',
    'Sejarah',
    'Biografi',
    'Science',
    'Teknologi',
    'Sastra',
    'Lainnya',
  ].obs;
  RxList selectedCategories = <String>[].obs;

  @override
  void dispose() {
    categoryController.dispose();
    titleController.dispose();
    authorController.dispose();
    publishedYearController.dispose();
    pageCountController.dispose();
    super.dispose();
  }

  void addCustomCategory(String value) {
    if (value.trim().isNotEmpty && !selectedCategories.contains(value)) {
      selectedCategories.add(value.trim());
    }
    categoryController.clear();
  }

  void addCategory(String category) {
    suggestedCategories.remove(category);
    selectedCategories.add(category);
  }

  void removeCategory(String category) {
    selectedCategories.remove(category);
    suggestedCategories.add(category);
  }

  

  Future<void> addBook() async {
    log(titleController.value.text);
    log(authorController.value.text);
    log(publishedYearController.value.text + pageCountController.text);
    log(categoryController.value.text);
  }
}
