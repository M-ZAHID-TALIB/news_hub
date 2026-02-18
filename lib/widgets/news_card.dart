import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:news_reader_app/controllers/bookmark_controller.dart';
import 'package:news_reader_app/models/article_model.dart';
import 'package:news_reader_app/utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class NewsCard extends StatelessWidget {
  final Article article;
  final BookmarkController bookmarkController = Get.find();

  NewsCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String formattedDate = "";
    try {
      if (article.publishedAt.isNotEmpty) {
        DateTime dateTime = DateTime.parse(article.publishedAt);
        formattedDate = DateFormat('MMM dd, yyyy • hh:mm a').format(dateTime);
      }
    } catch (e) {
      formattedDate = article.publishedAt;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              theme.brightness == Brightness.dark ? 0.2 : 0.04,
            ),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                article.urlToImage != null && article.urlToImage!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: article.urlToImage!,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 220,
                          color: theme.brightness == Brightness.dark
                              ? Colors.grey[900]
                              : Colors.grey[100],
                          child: const Center(
                            child: SpinKitPulse(color: AppColors.primary),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: 220,
                          color: theme.brightness == Brightness.dark
                              ? Colors.grey[900]
                              : Colors.grey[100],
                          child: Icon(
                            Icons.broken_image,
                            size: 50,
                            color: theme.colorScheme.outline.withOpacity(0.3),
                          ),
                        ),
                      )
                    : Container(
                        height: 220,
                        color: theme.brightness == Brightness.dark
                            ? Colors.grey[900]
                            : Colors.grey[100],
                        child: Icon(
                          Icons.image,
                          size: 50,
                          color: theme.colorScheme.outline.withOpacity(0.3),
                        ),
                      ),
                // Source Badge
                Positioned(
                  top: 15,
                  left: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      article.sourceName ?? "News",
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
                // Bookmark Button
                Positioned(
                  top: 10,
                  right: 10,
                  child: Obx(() {
                    bool isBookmarked = bookmarkController.isBookmarked(
                      article.title,
                    );
                    return Container(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: isBookmarked
                              ? AppColors.primary
                              : theme.textTheme.bodyMedium?.color,
                          size: 20,
                        ),
                        onPressed: () =>
                            bookmarkController.toggleBookmark(article),
                      ),
                    );
                  }),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.textTheme.bodyLarge?.color,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: theme.textTheme.bodySmall?.color,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        formattedDate,
                        style: GoogleFonts.outfit(
                          color: theme.textTheme.bodySmall?.color,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "Read more",
                        style: GoogleFonts.outfit(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 10,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
