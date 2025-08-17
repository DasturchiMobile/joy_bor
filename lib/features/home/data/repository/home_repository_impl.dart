import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:joy_bor/features/home/domain/entity/category.dart';
import 'package:joy_bor/features/home/domain/repository/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  @override
  Future<List<Category>> getCategories() async{
    final request = await firestore.collection("categories");
    final values = await request.get();
    final categories = values.docs.map((e) => Category.fromJson(e.data())).toList();
    print(categories.length);
    return categories;
  }
}