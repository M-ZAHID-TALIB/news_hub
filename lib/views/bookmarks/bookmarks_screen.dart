import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_reader_app/controllers/bookmark_controller.dart';
import 'package:news_reader_app/utils/colors.dart';
import 'package:news_reader_app/widgets/news_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BookmarkController bookmarkController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bookmarks",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textMain),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              onChanged: (value) => bookmarkController.searchBookmarks(value),
              decoration: InputDecoration(
                hintText: "Search bookmarks...",
                hintStyle: GoogleFonts.outfit(color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (bookmarkController.bookmarkedArticles.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.bookmark_border,
                        size: 80,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "No bookmarks yet",
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Articles you bookmark will appear here",
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                );
              }

              if (bookmarkController.filteredBookmarks.isEmpty) {
                return Center(
                  child: Text(
                    "No matching bookmarks found",
                    style: GoogleFonts.outfit(color: AppColors.textSecondary),
                  ),
                );
              }

              return ListView.builder(
                itemCount: bookmarkController.filteredBookmarks.length,
                itemBuilder: (context, index) {
                  return NewsCard(
                    article: bookmarkController.filteredBookmarks[index],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
