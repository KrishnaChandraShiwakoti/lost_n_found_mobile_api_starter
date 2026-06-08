import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lost_n_found/core/api/api_client.dart';
import 'package:lost_n_found/core/api/api_endpoints.dart';
import 'package:lost_n_found/features/category/data/datasources/category_datasource.dart';
import 'package:lost_n_found/features/category/data/models/category_api_model.dart';
import 'package:lost_n_found/features/category/data/models/category_hive_model.dart';

//provider for CategoryRemoteDatasource
final categoryRemoteDatasourceProvider = Provider<IRemoteCategoryDataSource>((
  ref,
) {
  final apiClient = ref.watch(apiClientProvider);
  return CategoryRemoteDatasource(apiClient: apiClient);
});

class CategoryRemoteDatasource implements IRemoteCategoryDataSource {
  final ApiClient _apiClient;

  CategoryRemoteDatasource({required ApiClient apiClient})
    : _apiClient = apiClient;
  @override
  Future<bool> createCategory(CategoryHiveModel category) {
    // TODO: implement createCategory
    throw UnimplementedError();
  }

  @override
  Future<bool> deleteCategory(String categoryId) {
    // TODO: implement deleteCategory
    throw UnimplementedError();
  }

  @override
  Future<List<CategoryApiModel>> getAllCategories() async {
    final response = await _apiClient.get(ApiEndpoints.categories);
    final data = response.data['data'] as List;
    return data.map((json) => CategoryApiModel.fromJson(json)).toList();
  }

  @override
  Future<CategoryApiModel?> getCategoryById(String categoryId) async {
    // TODO: implement getCategoryById
    throw UnimplementedError();
  }

  @override
  Future<bool> updateCategory(CategoryApiModel category) {
    // TODO: implement updateCategory
    throw UnimplementedError();
  }
}
