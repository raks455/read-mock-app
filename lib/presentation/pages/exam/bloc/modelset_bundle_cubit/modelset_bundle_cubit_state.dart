part of 'modelset_bundle_cubit_cubit.dart';

class ModelsetBundleCubitState {
  StateStatusEnum? status;
  StateStatusEnum? testActivityStatus;
  String? errorMessage;
  List<ModelSetBundle>? modelSetBundleList;
  ExamCategory? examCategory;

  List<ModelSet>? testActivityList;
  String? testActivityErrorMessage;

  ModelsetBundleCubitState({
    this.status = StateStatusEnum.initial,
    this.errorMessage,
    this.modelSetBundleList,
    this.examCategory,
    this.testActivityList,
    this.testActivityStatus = StateStatusEnum.initial,
    this.testActivityErrorMessage,
  });

  ModelsetBundleCubitState copyWith({
    StateStatusEnum? status,
    String? errorMessage,
    List<ModelSetBundle>? modelSetBundleList,
    ExamCategory? examCategory,
    List<ModelSet>? testActivityList,
    StateStatusEnum? testActivityStatus,
    String? testActivityErrorMessage,
  }) {
    return ModelsetBundleCubitState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      modelSetBundleList: modelSetBundleList ?? this.modelSetBundleList,
      examCategory: examCategory ?? this.examCategory,
      testActivityList: testActivityList ?? this.testActivityList,
      testActivityStatus: testActivityStatus ?? this.testActivityStatus,
      testActivityErrorMessage:
          testActivityErrorMessage ?? this.testActivityErrorMessage,
    );
  }
}
