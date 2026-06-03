import 'dart:developer';

import 'package:book_management_gas_app/controllers/book_controller.dart';
import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:book_management_gas_app/features/add_book/pages/add_book_screen.dart';
import 'package:book_management_gas_app/features/book/pages/detail_book_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchPage extends StatelessWidget {
  final BookController controller = Get.find<BookController>();
  SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        controller.clearSearch();
      },
      child: Scaffold(
        appBar: AppBar(
          title: TextField(
            onSubmitted: (value) {
              if (value.trim().isEmpty) return controller.clearSearch();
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
        body: Obx(() {
          if (controller.isSearching.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!controller.hasSearched.value) {
            return Center(
              child: Text(
                "Cari buku berdasarkan judul, penulis, atau ISBN",
                style: AppFonts.primary.copyWith(color: Colors.grey),
              ),
            );
          }

          if (controller.localResults.isEmpty &&
              controller.globalResults.isEmpty) {
            return Center(
              child: Text(
                "Buku tidak ditemukan",
                style: AppFonts.primary.copyWith(color: Colors.red),
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Dimiliki",
                    style: AppFonts.headline.copyWith(
                      fontSize: 16,
                      color: Colors.green[700], 
                    ),
                  ),
                  if (controller.localResults.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.localResults.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final book = controller.localResults[i];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            book.title,
                            style: AppFonts.primary.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            book.author,
                            style: AppFonts.primary.copyWith(fontSize: 12),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: Colors.grey,
                          ),
                          onTap: () {
                            Get.to(() => DetailBookPage(book: book));
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24), // Spasi antar section
                  ] else ...[
                    SizedBox(
                      height: 100,
                      width: Get.width,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.deepOrange[50],
                          ),
                          padding: EdgeInsets.all(8),
                          child: Center(
                            child: Text(
                              "Buku tidak ditemukan di perpustakaan. Coba cari di internet?",
                              style: AppFonts.primary.copyWith(
                                color: Colors.black54,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (controller.globalResults.isNotEmpty) ...[
                    Divider(height: 32, thickness: 1, color: Colors.grey[300]),
                    Text(
                      "Pencarian dari internet..",
                      style: AppFonts.headline.copyWith(
                        fontSize: 16,
                        color: Colors.blue[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.globalResults.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final book = controller.globalResults[i];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            book.title,
                            style: AppFonts.primary.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            book.author,
                            style: AppFonts.primary.copyWith(fontSize: 12),
                          ),
                          trailing: const Icon(Icons.add, color: Colors.blue),
                          onTap: () {
                            Get.to(() => AddBookScreen(), arguments: book);
                          },
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
