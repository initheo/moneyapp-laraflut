import 'package:money_tracker/data/model/category.dart';
import 'package:money_tracker/data/service/HttpService.dart';
import 'package:money_tracker/data/usecase/response/GetAllCategoryResponse.dart';

class CategoryRepository {
  final HttpService _httpService = HttpService();

  Future<List<Category>> getAllCategories() async {
    final response = await _httpService.get('categories');
    if (response.statusCode == 200) {
      final parsed = GetAllCategoryResponse.fromJson(response.body);
      return parsed.data
          .map((item) => Category(id: item.id, name: item.name, type: item.type))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<Category>> getIncomeCategories() async {
    final response = await _httpService.get('categories/income');
    if (response.statusCode == 200) {
      final parsed = GetAllCategoryResponse.fromJson(response.body);
      return parsed.data
          .map((item) => Category(id: item.id, name: item.name, type: item.type))
          .toList();
    } else {
      throw Exception('Failed to load income categories');
    }
  }

  Future<List<Category>> getExpenseCategories() async {
    final response = await _httpService.get('categories/expense');
    if (response.statusCode == 200) {
      final parsed = GetAllCategoryResponse.fromJson(response.body);
      return parsed.data
          .map((item) => Category(id: item.id, name: item.name, type: item.type))
          .toList();
    } else {
      throw Exception('Failed to load expense categories');
    }
  }

  Future<int> createCategory(String name, String type) async {
    final body = {'name': name, 'type': type};
    final response = await _httpService.post('categories', body);
    if (response.statusCode == 201) {
      return 1;
    } else {
      throw Exception('Failed to create category');
    }
  }

  Future<int> updateCategory(int id, String name, String type) async {
    final body = {'name': name, 'type': type};
    final response = await _httpService.put('categories/$id', body);
    if (response.statusCode == 200) {
      return 1;
    } else {
      throw Exception('Failed to update category');
    }
  }

  Future<int> deleteCategory(int id) async {
    final response = await _httpService.delete('categories/$id');
    if (response.statusCode == 200) {
      return 1;
    } else {
      throw Exception('Failed to delete category');
    }
  }
}
