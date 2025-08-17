import '../entity/category.dart';

abstract class HomeRepository {
  Future<List<Category>> getCategories();
}