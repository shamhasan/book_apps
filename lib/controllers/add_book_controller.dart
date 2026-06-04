import 'dart:developer';

import 'package:book_management_gas_app/core/constant/app_constants.dart';
import 'package:book_management_gas_app/di/application_module.dart';
import 'package:book_management_gas_app/model/book_item.dart';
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
  Rx isbn = "".obs;
  Rx imageUrl = "".obs;

  RxString errorMsg = "".obs;
  RxBool isSuccess = false.obs;
  RxBool isLoading = false.obs;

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
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is BookItem) {
      final BookItem book = Get.arguments as BookItem;
      authorController.text = book.author;
      titleController.text = book.title;
      publishedYearController.text = book.publishYear.toString();
      pageCountController.text = book.pageCount.toString();
      isbn.value = book.isbn;
      categoryController.text = book.category;
      imageUrl.value = book.thumbnail;
      if (book.category.isNotEmpty) {
        selectedCategories.add(book.category);
      }
    }
  }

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
    isLoading.value = true;
    BookItem newBook = BookItem(
      isbn: isbn.value,
      title: titleController.text,
      author: authorController.text,
      publishYear: publishedYearController.text,
      pageCount: pageCountController.text,
      thumbnail: imageUrl.value,
      status: statusController.string,
      borrower: "",
      borrowingDate: "",
      category: categoryController.text,
    );
    try {
      final result = await bookRepository.createBook(newBook);
      result.fold(
        (error) {
          errorMsg.value = error;
          log(errorMsg.value, name: "Error Controller");
        },
        (succes) {
          isSuccess.value = true;
          log(succes.title, name: "New Book Title");
        },
      );
    } catch (e) {
      errorMsg.value = e.toString();
      log(errorMsg.value);
    }
  }
}
