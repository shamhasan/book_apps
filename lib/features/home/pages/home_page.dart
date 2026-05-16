import 'dart:developer';

import 'package:book_management_gas_app/controllers/book_controller.dart';
import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:book_management_gas_app/di/application_module.dart';
import 'package:book_management_gas_app/features/add_book/pages/add_book_screen.dart';
import 'package:book_management_gas_app/features/book/pages/detail_book_page.dart';
import 'package:book_management_gas_app/features/home/components/custom_card_book.dart';
import 'package:book_management_gas_app/features/home/components/custom_filter_bottom_sheet.dart';
import 'package:book_management_gas_app/services/repository/book_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return _HomeContent();
  }
}

class _HomeContent extends StatelessWidget {
  final BookController controller = Get.put(BookController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(0, 73, 59, 59),
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 120,
        title: Text(
          'Perpustakaan Digital',
          style: AppFonts.headline.copyWith(fontSize: 32),
        ),
        bottom: PreferredSize(
          preferredSize: Size.copy(Size(double.infinity, 50)),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Flexible(
                      child: TextField(
                        onSubmitted: (value) {
                          controller.searchByKeywords(value);
                          log(controller.globalResults.toJson());
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[200],
                          focusColor: Colors.blue,
                          hintText: 'Cari buku',
                          hintStyle: AppFonts.primary,
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey[200]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                      ),
                      child: IconButton(
                        icon: Icon(Icons.filter_alt),
                        onPressed: () {
                          showFilterBottomSheet(context);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Obx(
                  () => Container(
                    height: 30,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: controller.categories.length,
                      itemBuilder: (context, index) {
                        final category = controller.categories[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Container(
                            height: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.grey,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Center(child: Text(category)),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isSearching.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.books.isEmpty) {
          return const Center(child: Text("Belum ada buku di perpustakaan"));
        }

        return RefreshIndicator(
          onRefresh: () async {
            controller.onInit();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListView.builder(
              itemCount: controller.books.length,
              itemBuilder: (context, i) {
                // PERBAIKAN 3: Ambil data buku spesifik dari controller
                final book = controller.books[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      log("Card $i tapped - Judul: ${book.title}");
                      Get.to(() => DetailBookPage(book: book,));
                    },
                    child: CustomCardBook(
                      imageUrl: book.thumbnail,
                      title: book.title,
                      author: book.author,
                      category: book.category,
                      status: book.status,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }),
      floatingActionButtonLocation: CustomFABLocation(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent[400],
        shape: CircleBorder(),
        foregroundColor: Colors.black,
        onPressed: () {
          Get.to(() => AddBookScreen());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class CustomFABLocation extends FloatingActionButtonLocation {
  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final double fabX = scaffoldGeometry.scaffoldSize.width - 70;
    final double fabY = scaffoldGeometry.scaffoldSize.height - 100;
    return Offset(fabX, fabY);
  }
}
