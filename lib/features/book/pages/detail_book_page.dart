import 'dart:ui';

import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailBookPage extends StatelessWidget {
  const DetailBookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Detail Buku'),
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(color: Colors.black.withOpacity(0.2)),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: 370,
              width: double.infinity,
              color: Colors.grey,
              child: Center(child: Text('Gambar Buku')),
            ),
            Column(
              children: [
                SizedBox(height: 350),
                Container(
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Judul Buku',
                            style: AppFonts.headline.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CardDetailBook(
                                title: "Tahun Terbit:",
                                subtitle: "2023",
                              ),
                              CardDetailBook(
                                title: "Halaman:",
                                subtitle: "300",
                              ),
                              CardDetailBook(title: "Bahasa:", subtitle: "ID"),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text('Kategori', style: AppFonts.bodyLarge),
                          SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(5, (i) {
                              return Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.grey[300]!),
                                  color: Colors.grey[100],
                                ),
                                child: Text(
                                  'Kategori $i',
                                  style: AppFonts.primary.copyWith(
                                    fontSize: 12,
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(height: 16),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.orange[100],
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.grey[300]!,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.amber[100],
                                  ),
                                  margin: EdgeInsets.all(16),
                                  child: Icon(
                                    Icons.book,
                                    size: 68,
                                    color: Colors.orange[400],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            'Status Buku :',
                                            style: AppFonts.bodyMedium.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: Colors.green[100],
                                              border: Border.all(
                                                color: Colors.green[400]!,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Text(
                                              'Tersedia',
                                              style: AppFonts.bodyMedium
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.green[400],
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      // Status Indicator
                                      SizedBox(height: 8),
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                            0.5,
                                        child: Text(
                                          "Deskripsi Buku : Lorem ipsum dolor sit amet consectetur adipiscing elit. Sit amet consectetur adipiscing elit quisque faucibus ex. Adipiscing elit quisque faucibus ex sapien vitae pellentesque.",
                                          style: AppFonts.bodyMedium.copyWith(
                                            color: Colors.grey[600],
                                          ),
                                          textAlign: TextAlign.justify,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),
                          Text('Sinopsis Buku', style: AppFonts.bodyLarge),
                          SizedBox(height: 8),
                          Text(
                            "Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.",
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.dialog(
                    AlertDialog(
                      title: Text('Ubah Status Buku'),
                      content: Column(
                        children: [
                          Text(
                            'Apakah Anda yakin ingin mengubah status buku ini?',
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey[100],
                            ),
                            width: double.infinity,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 15,
                                    height: 15,
                                    decoration: BoxDecoration(
                                      color: Colors.green[400],
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Tersedia',
                                    style: AppFonts.bodyMedium.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(child: SizedBox(),),
                                  Radio(
                                    fillColor: MaterialStateProperty.all(Colors.grey[400]),
                                    value: 0,
                                    groupValue: 0,
                                    onChanged: (value) {},
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: Text('Batal'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Logika untuk mengubah status buku
                            Get.back();
                          },
                          child: Text('Ubah'),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  width: (Get.width - 16) * 0.6,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      'Ubah Status',
                      style: AppFonts.bodyLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                width: Get.width * 0.15,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(Icons.edit, color: Colors.grey[700])),
              ),
              Container(
                width: Get.width * 0.15,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Icon(Icons.delete, color: Colors.red[400]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CardDetailBook extends StatelessWidget {
  final String title;
  final String subtitle;
  const CardDetailBook({
    required this.title,
    required this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey[300]!,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Text(
              title,
              style: AppFonts.bodyMedium.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              subtitle,
              style: AppFonts.bodyLarge.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
