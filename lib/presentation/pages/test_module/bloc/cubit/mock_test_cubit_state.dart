part of 'mock_test_cubit_cubit.dart';

class MockTestCubitState {
  StateStatusEnum? modelsetDetailsStatus;
  String? modelsetDetailsError;
  ModelSetDetails? modelsetDetails;
  int? currentIndex;
  Duration? duration;
  bool? isGridDrawer;
  BuildContext? context;

  StateStatusEnum? submitTestStatus;
  String? submitTestError;
  TestResult? testResult;

  MockTestCubitState(
      {this.modelsetDetailsStatus = StateStatusEnum.initial,
      this.modelsetDetailsError,
      this.modelsetDetails,
      this.currentIndex,
      this.isGridDrawer = true,
      this.duration = const Duration(seconds: 0),
      this.submitTestStatus = StateStatusEnum.initial,
      this.submitTestError,
      this.context,
      this.testResult});

  MockTestCubitState copyWith({
    StateStatusEnum? modelsetDetailsStatus,
    String? modelsetDetailsError,
    ModelSetDetails? modelsetDetails,
    Duration? duration,
    int? cuurentIndex,
    bool? isGridDrawer,
    StateStatusEnum? submitTestStatus,
    String? submitTestError,
    TestResult? testResult,
    BuildContext? context,
  }) {
    return MockTestCubitState(
      modelsetDetailsStatus:
          modelsetDetailsStatus ?? this.modelsetDetailsStatus,
      modelsetDetailsError: modelsetDetailsError ?? this.modelsetDetailsError,
      modelsetDetails: modelsetDetails ?? this.modelsetDetails,
      duration: duration ?? this.duration,
      currentIndex: cuurentIndex ?? this.currentIndex,
      isGridDrawer: isGridDrawer ?? this.isGridDrawer,
      submitTestStatus: submitTestStatus ?? this.submitTestStatus,
      submitTestError: submitTestError ?? this.submitTestError,
      testResult: testResult ?? this.testResult,
      context: context ?? this.context,
    );
  }
}
