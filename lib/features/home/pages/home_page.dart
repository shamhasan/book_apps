import 'dart:developer';

import 'package:book_management_gas_app/controllers/book_controller.dart';
import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:book_management_gas_app/features/add_book/pages/add_book_screen.dart';
import 'package:book_management_gas_app/features/book/pages/detail_book_page.dart';
import 'package:book_management_gas_app/features/home/components/custom_card_book.dart';
import 'package:book_management_gas_app/features/home/components/custom_filter_bottom_sheet.dart';
import 'package:book_management_gas_app/features/search/pages/search_page.dart';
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
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => SearchPage());
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey[200],
                          ),
                          height: 50,
                          child: Row(
                            children: [
                              const SizedBox(width: 16),
                              const Icon(Icons.search, color: Colors.grey),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Cari buku',
                                  style: AppFonts.bodyXL.copyWith(
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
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
                Obx(() {
                  return Container(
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
                  );
                }),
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

        Widget buildBookList(List listData, {required bool showStatus}) {
          return ListView.builder(
            itemCount: listData.length,
            itemBuilder: (context, i) {
              final book = listData[i];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 8.0,
                ),
                child: GestureDetector(
                  onTap: () {
                    log("Card $i tapped - Judul: ${book.title}");
                    Get.to(() => DetailBookPage(book: book));
                  },
                  child: CustomCardBook(
                    imageUrl: book.thumbnail,
                    title: book.title,
                    author: book.author,
                    category: book.category,
                    showStatus: showStatus,
                    status: showStatus ? book.status : "",
                  ),
                ),
              );
            },
          );
        }

        // --- SKENARIO 1: BELUM MENCARI SAMA SEKALI ---
        if (!controller.hasSearched.value) {
          if (controller.books.isEmpty) {
            return const Center(child: Text("Belum ada buku di perpustakaan"));
          }
          return RefreshIndicator(
            onRefresh: () async {
              controller.hasSearched.value = false;
              await controller.fetchBooks();
              await controller.fetchCategories();
            },
            child: buildBookList(controller.books, showStatus: true),
          );
        }

        // --- SKENARIO 2: KETEMU DI DATABASE LOKAL (GAS) ---
        if (controller.localResults.isNotEmpty) {
          return buildBookList(controller.localResults, showStatus: true);
        }

        // --- SKENARIO 3: LOKAL KOSONG, TAPI GOOGLE BOOKS ADA ---
        if (controller.globalResults.isNotEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.orange),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Buku ini belum ada di perpustakaan. Berikut rekomendasi dari Google Books:",
                          style: AppFonts.primary.copyWith(
                            color: Colors.black87,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Rekomendasi Buku",
                  style: AppFonts.headline.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: buildBookList(
                    controller.globalResults,
                    showStatus: false,
                  ),
                ),
              ],
            ),
          );
        }
        return const Center(child: Text("Buku tidak ditemukan"));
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
