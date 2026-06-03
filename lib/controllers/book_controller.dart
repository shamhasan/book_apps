import 'dart:developer';

import 'package:book_management_gas_app/di/application_module.dart';
import 'package:book_management_gas_app/model/book_item.dart';
import 'package:book_management_gas_app/services/repository/book_repository.dart';
import 'package:book_management_gas_app/services/repository/google_book_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookController extends GetxController {
  final BookRepository bookRepository = locator<BookRepository>();
  final GoogleBookRepository googleBookRepository =
      locator<GoogleBookRepository>();

  RxList books = <BookItem>[].obs;
  RxList categories = <String>[].obs;
  RxString errorMsg = "".obs;

  RxList globalResults = <BookItem>[].obs;
  RxList localResults = <BookItem>[].obs;
  RxBool isSearching = false.obs;
  RxBool hasSearched = false.obs;

  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final isbnController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
    fetchCategories();
  }

  void clearSearch() {
    // searchController.clear(); // Hapus teks di kotaknya
    hasSearched.value = false; // Kembalikan status ke false
    localResults.clear(); // Bersihkan memori pencarian lokal
    globalResults.clear(); // Bersihkan memori pencarian google
    errorMsg.value = "";

    // Opsional: Hilangkan keyboard dari layar
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> fetchBooks() async {
    isSearching.value = true;
    final result = await bookRepository.getAllBooks();
    result.fold(
      (error) {
        log('Error fetching books: $error');
        isSearching.value = false;
      },
      (fetchedBooks) {
        this.books.assignAll(fetchedBooks);
        isSearching.value = false;
        log('Fetched ${books.length} books');
      },
    );
  }

  Future<void> fetchCategories() async {
    isSearching.value = true;
    final result = await bookRepository.getAllCategories();
    result.fold(
      (error) {
        log('Error fetching categories: $error');
        isSearching.value = false;
      },
      (fetchedCategories) {
        this.categories.assignAll(fetchedCategories);
        isSearching.value = false;
        log('Fetched ${categories.length} categories');
      },
    );
  }

  Future<void> searchByKeywords(String keyword) async {
    if (keyword.trim().isEmpty) {
      errorMsg.value = "Keyword tidak boleh kosong";
      return;
    }

    isSearching.value = true;
    hasSearched.value = true;
    errorMsg.value = "";

    localResults.clear();
    globalResults.clear();

    final result = await bookRepository.searchBooks(keyword);
    result.fold(
      (error) {
        errorMsg.value = error.toString();
      },
      (books) {
        localResults.addAll(books);
      },
    );

    if (localResults.isEmpty) {
      final globalResponse = await googleBookRepository.searchByKeyword(
        keyword,
      );

      globalResponse.fold(
        (error) {
          errorMsg.value = error.toString();
        },
        (dataGlobal) {
          globalResults.assignAll(dataGlobal);
        },
      );
      for (var book in globalResults) {
        log("Buku ketemu: ${book.title} - ${book.author} - ${book.thumbnail}");
      }
    }
    isSearching.value = false;
  }
}
