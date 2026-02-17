import 'package:get/get.dart';
import 'package:news_reader_app/models/article_model.dart';
import 'package:news_reader_app/services/news_service.dart';

class NewsController extends GetxController {
  final NewsService _newsService = NewsService();

  var isLoading = true.obs;
  var articles = <Article>[].obs;
  var selectedCategory = 'general'.obs;
  var searchQuery = ''.obs;

  final categories = [
    'business',
    'entertainment',
    'general',
    'health',
    'science',
    'sports',
    'technology',
  ];

  @override
  void onInit() {
    fetchNews();
    super.onInit();
  }

  void fetchNews() async {
    try {
      isLoading(true);
      var fetchedArticles = await _newsService.fetchNews(
        category: selectedCategory.value,
        query: searchQuery.value,
      );
      articles.assignAll(fetchedArticles);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void changeCategory(String category) {
    searchQuery.value = ''; // Clear search when changing category
    selectedCategory.value = category;
    fetchNews();
  }

  void searchNews(String query) {
    searchQuery.value = query;
    fetchNews();
  }
}
