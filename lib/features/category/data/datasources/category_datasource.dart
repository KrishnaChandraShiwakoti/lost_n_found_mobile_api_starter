import 'package:lost_n_found/features/category/data/models/category_api_model.dart';
import 'package:lost_n_found/features/category/data/models/category_hive_model.dart';

abstract interface class ICategoryDataSource {
  Future<List<CategoryHiveModel>> getAllCategories();
  Future<CategoryHiveModel?> getCategoryById(String categoryId);
  Future<bool> createCategory(CategoryHiveModel category);
  Future<bool> updateCategory(CategoryHiveModel category);
  Future<bool> deleteCategory(String categoryId);
}

abstract interface class IRemoteCategoryDataSource {
  Future<List<CategoryApiModel>> getAllCategories();
  Future<CategoryApiModel?> getCategoryById(String categoryId);
  Future<bool> createCategory(CategoryHiveModel category);
  Future<bool> updateCategory(CategoryApiModel category);
  Future<bool> deleteCategory(String categoryId);
}
