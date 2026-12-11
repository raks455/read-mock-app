import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/core/di/locator.dart';
import 'package:readmock/domain/model/category.dart';
import 'package:readmock/domain/repository/exam_repository.dart';

import '../../../../../core/utils/local_prefs.dart';
import '../../../../../domain/model/modelset.dart';

part 'modelset_bundle_cubit_state.dart';

class ModelsetBundleCubitCubit extends Cubit<ModelsetBundleCubitState> {
  final ExamCategoryRepository _examCategoryRepository;
  ModelsetBundleCubitCubit(
    this._examCategoryRepository,
  ) : super(ModelsetBundleCubitState());

  void getModelSetBundle() async {
    var category = await getInstance<LocalPrefs>().getExamCategory();
    // if (state.examCategory == null || state.examCategory!.id != category!.id) {
    emit(state.copyWith(
        status: StateStatusEnum.loading, examCategory: category));
    final result =
        await _examCategoryRepository.getModelSetBundle(category!.id!);
    result.fold(
      (failure) => emit(state.copyWith(
        status: StateStatusEnum.error,
        errorMessage: failure.message,
      )),
      (data) => emit(state.copyWith(
        status: StateStatusEnum.success,
        modelSetBundleList: data,
      )),
    );
    // }
  }

  //Get Test Activity

  void getTestActivity() async {
    var category = await getInstance<LocalPrefs>().getExamCategory();
    // if (state.examCategory == null ||
    //     state.examCategory!.id != category!.id ||
    //     state.testActivityList == null) {
    emit(state.copyWith(
        testActivityStatus: StateStatusEnum.loading, examCategory: category));
    final result = await _examCategoryRepository.getTestActivity(category!.id!);
    result.fold(
      (failure) => emit(state.copyWith(
        testActivityStatus: StateStatusEnum.error,
        testActivityErrorMessage: failure.message,
      )),
      (data) => emit(state.copyWith(
        testActivityStatus: StateStatusEnum.success,
        testActivityList: data,
      )),
    );
  }
}
