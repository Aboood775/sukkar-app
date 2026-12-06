import 'entities.dart';

abstract interface class MenuRepository {
  Future<List<Category>> fetchCategories();

  /// Products filtered by category, by a search query (Arabic or English
  /// name), or by explicit ids. Filters combine; all are optional.
  Future<List<Product>> fetchProducts({String? categoryId, String? query, List<String>? ids});

  Future<List<Product>> fetchFeatured({int limit = 8});
}
