import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:readmock/domain/repository/exam_repository.dart';

import '../../../../../domain/model/category.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final ExamCategoryRepository _examCategoryRepository;
  CategoryCubit(
    this._examCategoryRepository,
  ) : super(CategoryInitial());

  Future<void> getCategories() async {
    emit(CategoryLoading());
    final result = await _examCategoryRepository.getExamCategories();
    result.fold(
      (failure) => emit(CategoryError(failure.message)),
      (data) => emit(CategoryLoaded(data)),
    );
  }
}
