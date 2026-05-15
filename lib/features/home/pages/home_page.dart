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
                // Search and Filter Row
                Row(
                  children: [
                    Flexible(
                      child: TextField(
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
                // Status Filter Chips
                Container(
                  height: 30,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Container(
                          height: 30,
                          width: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.grey,
                          ),
                          child: Center(child: Text('Status $index')),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Flexible(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child:
                    // Card Book
                    GestureDetector(
                      onTap: (  ) {
                        log("Card $index tapped");
                        Get.to(DetailBookPage());
                      },
                      child: CustomCardBook(index: index + 1)),
              );
            },
          ),
        ),
      ),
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
