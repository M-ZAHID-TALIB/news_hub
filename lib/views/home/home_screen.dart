// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_reader_app/controllers/auth_controller.dart';
import 'package:news_reader_app/controllers/bookmark_controller.dart';
import 'package:news_reader_app/controllers/news_controller.dart';
import 'package:news_reader_app/utils/colors.dart';
import 'package:news_reader_app/widgets/news_card.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final newsController = Get.put(NewsController());
  final bookmarkController = Get.put(BookmarkController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "NewsHub",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.bookmarks_outlined,
              color: AppColors.textMain,
            ),
            onPressed: () => Get.toNamed('/bookmarks'),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.textMain),
            onPressed: () => AuthController.instance.logout(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Categories
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: newsController.categories.length,
              itemBuilder: (context, index) {
                String category = newsController.categories[index];
                return Obx(() {
                  bool isSelected =
                      newsController.selectedCategory.value == category;
                  return GestureDetector(
                    onTap: () => newsController.changeCategory(category),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.grey[300]!,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          category.capitalizeFirst!,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              onChanged: (value) => newsController.searchNews(value),
              decoration: InputDecoration(
                hintText: "Search news...",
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
          // News List
          Expanded(
            child: Obx(() {
              if (newsController.isLoading.value) {
                return const Center(
                  child: SpinKitFadingCircle(
                    color: AppColors.primary,
                    size: 50.0,
                  ),
                );
              }

              if (newsController.articles.isEmpty) {
                return const Center(child: Text("No news found"));
              }

              return ListView.builder(
                itemCount: newsController.articles.length,
                itemBuilder: (context, index) {
                  return NewsCard(article: newsController.articles[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
