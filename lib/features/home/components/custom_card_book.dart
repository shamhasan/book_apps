import 'package:book_management_gas_app/core/themes/app_fonts.dart';
import 'package:flutter/material.dart';

class CustomCardBook extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String category;
  final String author;
  final String? status;
  final bool? showStatus;
  const CustomCardBook({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.category,
    this.status = "Ada",
    this.showStatus = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 238, 238, 238),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 4,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              height: 160,
              width: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: Text(
                    title,
                    style: AppFonts.titleLarge.copyWith(
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  author,
                  style: AppFonts.subtitle.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.grey[400],
                  ),
                  child: Text(
                    'Kategori: $category',
                    style: AppFonts.bodyMedium,
                  ),
                ),
                SizedBox(height: 8),

                showStatus!
                    ? Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.green[400],
                        ),
                        child: Text(
                          'Status: $status',
                          style: AppFonts.bodyMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
