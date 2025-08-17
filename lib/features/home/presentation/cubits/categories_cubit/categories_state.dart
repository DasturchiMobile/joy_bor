part of 'categories_cubit.dart';

@freezed
class CategoriesState with _$CategoriesState {
  const factory CategoriesState.loading() = _Loading;
  const factory CategoriesState.success(List<Category> categories) = _Success;
  const factory CategoriesState.failure(Failure failure) = _Failure;
}
