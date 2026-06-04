import 'package:book_management_gas_app/controllers/add_book_controller.dart';
import 'package:book_management_gas_app/core/constant/app_constants.dart';
import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:book_management_gas_app/model/book_item.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBookScreen extends StatelessWidget {
  const AddBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddBookController addBookC = Get.put(AddBookController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Tambah Buku', style: AppFonts.headline),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.white38,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Obx(() {
                    final String currentImage = addBookC.imageUrl.value;
                    if (currentImage.isNotEmpty) {
                      return DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          color: Colors.grey,
                          strokeWidth: 2,
                          dashPattern: [6, 4],
                          radius: Radius.circular(12),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Image.network(
                              currentImage,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                        ),
                      );
                    }
                    return GestureDetector(
                      onTap: () => Get.snackbar(
                        'Fitur Belum Tersedia',
                        'Fitur scan barcode ISBN belum diimplementasikan.',
                        backgroundColor: Colors.yellow,
                        colorText: Colors.black,
                      ),
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          color: Colors.grey,
                          strokeWidth: 2,
                          dashPattern: [6, 4],
                          radius: Radius.circular(12),
                        ),
                        child: Container(
                          height: 150,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.camera_alt_rounded,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Ketuk untuk scan barcode ISBN',
                                  style: AppFonts.bodyLarge,
                                ),
                                Text(
                                  'Otomatis melengkapi data buku',
                                  style: AppFonts.primary.copyWith(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: addBookC.titleController,
                  decoration: InputDecoration(
                    labelText: 'Cari atau masukkan judul buku',
                    suffixIcon: Icon(Icons.book),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: addBookC.authorController,
                  decoration: InputDecoration(
                    labelText: 'Nama Penulis',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: addBookC.publishedYearController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Tahun Terbit',
                          suffixIcon: IconButton(
                            icon: Icon(Icons.date_range),
                            onPressed: () {
                              CalendarDatePicker(
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1500),
                                lastDate: DateTime.now(),
                                onDateChanged: (date) {
                                  addBookC.publishedYearController.text = date
                                      .year
                                      .toString();
                                },
                              );
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        controller: addBookC.pageCountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Jumlah Halaman',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  "Kategori",
                  textAlign: TextAlign.start,
                  style: AppFonts.primary.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Obx(
                  () => Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 4.0,
                            children: addBookC.selectedCategories.map((e) {
                              return ActionChip(
                                label: Text("$e  -"),
                                onPressed: () {
                                  addBookC.removeCategory(e);
                                },
                                shape: StadiumBorder(),
                              );
                            }).toList(),
                          ),
                          TextField(
                            controller: addBookC.categoryController,
                            decoration: InputDecoration(
                              labelText: 'Cari atau masukkan kategori',
                            ),
                            style: AppFonts.primary.copyWith(
                              color: Colors.black,
                            ),
                            onSubmitted: (value) {
                              addBookC.addCustomCategory(value);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Obx(
                  () => Wrap(
                    spacing: 8.0,
                    children: addBookC.suggestedCategories.map((e) {
                      return ActionChip(
                        label: Text("$e  +"),
                        onPressed: () {
                          addBookC.addCategory(e);
                        },
                        shape: StadiumBorder(),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Status Buku",
                  textAlign: TextAlign.start,
                  style: AppFonts.primary.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: addBookC.statusController.value,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  items: AppConstants.bookStatus.entries.map((entry) {
                    return DropdownMenuItem<String>(
                      value: entry.value,
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: entry.key,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(entry.value),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      addBookC.statusController.value = value;
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            addBookC.addBook();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            'Simpan Buku',
            style: AppFonts.bodyLarge.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
