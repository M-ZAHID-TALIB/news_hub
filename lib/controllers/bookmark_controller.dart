import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:news_reader_app/models/article_model.dart';

class BookmarkController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var bookmarkedArticles = <Article>[].obs;
  var filteredBookmarks = <Article>[].obs;
  var isLoading = false.obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Fetch bookmarks when user is available
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        fetchBookmarks();
      } else {
        bookmarkedArticles.clear();
      }
    });
  }

  void fetchBookmarks() {
    String? uid = _auth.currentUser?.uid;
    if (uid == null) return;

    _firestore
        .collection('users')
        .doc(uid)
        .collection('bookmarks')
        .snapshots()
        .listen((snapshot) {
          bookmarkedArticles.value = snapshot.docs
              .map((doc) => Article.fromJson(doc.data()))
              .toList();
          _applySearch();
        });
  }

  void searchBookmarks(String query) {
    searchQuery.value = query;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.isEmpty) {
      filteredBookmarks.assignAll(bookmarkedArticles);
    } else {
      filteredBookmarks.assignAll(
        bookmarkedArticles.where((article) {
          return article.title.toLowerCase().contains(
                searchQuery.value.toLowerCase(),
              ) ||
              (article.description?.toLowerCase().contains(
                    searchQuery.value.toLowerCase(),
                  ) ??
                  false);
        }).toList(),
      );
    }
  }

  Future<void> toggleBookmark(Article article) async {
    String? uid = _auth.currentUser?.uid;
    if (uid == null) {
      Get.snackbar("Auth Required", "Please login to bookmark articles");
      return;
    }

    bool isAlreadyBookmarked = bookmarkedArticles.any(
      (a) => a.title == article.title,
    );

    try {
      if (isAlreadyBookmarked) {
        // Remove from Firestore
        var snapshot = await _firestore
            .collection('users')
            .doc(uid)
            .collection('bookmarks')
            .where('title', isEqualTo: article.title)
            .get();
        for (var doc in snapshot.docs) {
          await doc.reference.delete();
        }
      } else {
        // Add to Firestore
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('bookmarks')
            .add(article.toJson());
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update bookmark: $e");
    }
  }

  bool isBookmarked(String title) {
    return bookmarkedArticles.any((article) => article.title == title);
  }
}
