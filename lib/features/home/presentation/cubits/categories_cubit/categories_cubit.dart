import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:joy_bor/core/failure/failure_model.dart';
import 'package:joy_bor/features/home/domain/entity/category.dart';
import 'package:joy_bor/features/home/domain/repository/home_repository.dart';

part 'categories_state.dart';
part 'categories_cubit.freezed.dart';


@injectable
class CategoriesCubit extends Cubit<CategoriesState> {
  final HomeRepository _homeRepository;
  CategoriesCubit(this._homeRepository) : super(const CategoriesState.loading());

  void getCategories() async {
    emit(const CategoriesState.loading());
    try {
      final categories = await _homeRepository.getCategories();
      emit(CategoriesState.success(categories));
    }catch(e){
      emit(CategoriesState.failure(Failure(message: e.toString())));
    }
  }
}