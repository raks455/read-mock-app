import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/domain/repository/exam_repository.dart';
import 'package:readmock/presentation/pages/test_module/pages/result_screen.dart';

import '../../../../../data/request/submit_test_request.dart';
import '../../../../../domain/model/modelset_details.dart';
import '../../../../../domain/model/test_result.dart';

part 'mock_test_cubit_state.dart';

class MockTestCubitCubit extends Cubit<MockTestCubitState> {
  final ExamCategoryRepository _examCategoryRepository;
  MockTestCubitCubit(
    this._examCategoryRepository,
  ) : super(MockTestCubitState());

  late PageController pageViewController;

  Timer? timer;

  //Global Scaffold Key
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void getModelTestDetails(int id) {
    pageViewController = PageController(initialPage: 0);

    emit(state.copyWith(
        submitTestStatus: StateStatusEnum.initial,
        duration: const Duration(seconds: 0),
        modelsetDetailsStatus: StateStatusEnum.loading,
        cuurentIndex: 0));
    _examCategoryRepository.getModelSetDetails(id).then((value) {
      value.fold((l) {
        emit(state.copyWith(
            modelsetDetailsStatus: StateStatusEnum.error,
            modelsetDetailsError: l.message));
      }, (r) {
        emit(state.copyWith(
            modelsetDetailsStatus: StateStatusEnum.success,
            modelsetDetails: r));
        startTimer();

        setIsVisited();
      });
    });
  }

  void setContext(BuildContext context) {
    emit(state.copyWith(context: context));
  }

  void startTimer() {
    emit(state.copyWith(
        duration: Duration(minutes: state.modelsetDetails!.meta!.time ?? 0)));

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.duration!.inSeconds == 0) {
        timer.cancel();
        submitTest(state.context!);
      } else {
        emit(state.copyWith(
            duration: state.duration! - const Duration(seconds: 1)));
      }
    });
  }

  // Filter according to the question type

  //String get Two Digit Time Format hour, minute, second

  String get twoDigitTimeFormat {
    final twoDigitHours = state.duration!.inHours.toString().padLeft(2, '0');
    final twoDigitMinutes =
        (state.duration!.inMinutes % 60).toString().padLeft(2, '0');
    final twoDigitSeconds =
        (state.duration!.inSeconds % 60).toString().padLeft(2, '0');
    return '$twoDigitHours:$twoDigitMinutes:$twoDigitSeconds';
  }

  // Next Question
  void nextQuestion() {
    if (state.currentIndex! < state.modelsetDetails!.questions!.length - 1) {
      emit(state.copyWith(cuurentIndex: state.currentIndex! + 1));
      pageViewController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);

      setIsVisited();
    }
  }
  //Filter Question section wise

  void filterQuestion(int sectionId) {
    final index = state.modelsetDetails!.questions!
        .indexWhere((element) => element.section == sectionId);
    if (index != -1) {
      emit(state.copyWith(cuurentIndex: index));
      pageViewController.animateToPage(index,
          duration: const Duration(milliseconds: 300), curve: Curves.ease);

      setIsVisited();
    }
  }

  void selectedQuestion(int index) {
    if (state.currentIndex! < state.modelsetDetails!.questions!.length - 1) {
      emit(state.copyWith(cuurentIndex: index));
      pageViewController.animateToPage(index,
          duration: const Duration(milliseconds: 300), curve: Curves.ease);

      setIsVisited();
    }
  }

  bool get isLastQuestion => state.modelsetDetails == null
      ? false
      : state.currentIndex! == state.modelsetDetails!.questions!.length - 1;

  // Previous Question
  void previousQuestion() {
    if (state.currentIndex! > 0) {
      emit(state.copyWith(cuurentIndex: state.currentIndex! - 1));
      pageViewController.previousPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);

      setIsVisited();
    }
  }

  // Select Option

  void selectOption(Option option) {
    print('Option Selected');
    final question = state.modelsetDetails!.questions![state.currentIndex!];
    List<Question> updatedQuestions = [];

    if (question.selectedOption == null) {
      final updatedQuestion =
          question.copyWith(selectedOption: option, isAnswered: true);
      updatedQuestions = state.modelsetDetails!.questions!
          .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
          .toList();
    } else {
      if (option == question.selectedOption) {
        final updatedQuestion =
            question.copyWith(selectedOption: Option(), isAnswered: false);
        updatedQuestions = state.modelsetDetails!.questions!
            .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
            .toList();
      } else {
        final updatedQuestion =
            question.copyWith(selectedOption: option, isAnswered: true);
        updatedQuestions = state.modelsetDetails!.questions!
            .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
            .toList();
      }
    }

    print('ss');

    final updatedModelSetDetails =
        state.modelsetDetails!.copyWith(questions: updatedQuestions);
    emit(state.copyWith(modelsetDetails: updatedModelSetDetails));
  }

  //SetISAnswered
  void setIsAnswered(bool isAnswered) {
    final question = state.modelsetDetails!.questions![state.currentIndex!];

    final updatedQuestion = question.copyWith(isAnswered: isAnswered);
    final updatedQuestions = state.modelsetDetails!.questions!
        .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
        .toList();

    final updatedModelSetDetails =
        state.modelsetDetails!.copyWith(questions: updatedQuestions);
    emit(state.copyWith(modelsetDetails: updatedModelSetDetails));
  }

  //SetIsMarked
  void setIsMarked() {
    final question = state.modelsetDetails!.questions![state.currentIndex!];

    final updatedQuestion = question.copyWith(isMarked: !question.isMarked!);
    final updatedQuestions = state.modelsetDetails!.questions!
        .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
        .toList();

    final updatedModelSetDetails =
        state.modelsetDetails!.copyWith(questions: updatedQuestions);
    emit(state.copyWith(modelsetDetails: updatedModelSetDetails));
  }

  //SetIsVisited
  void setIsVisited() {
    final question = state.modelsetDetails!.questions![state.currentIndex!];

    final updatedQuestion = question.copyWith(isVisited: true);
    final updatedQuestions = state.modelsetDetails!.questions!
        .map((e) => e.id == updatedQuestion.id ? updatedQuestion : e)
        .toList();

    final updatedModelSetDetails =
        state.modelsetDetails!.copyWith(questions: updatedQuestions);
    emit(state.copyWith(modelsetDetails: updatedModelSetDetails));
  }

  // **************** Drawer Functionality  ****************

  void changeDrawerView(bool isGrid) {
    emit(state.copyWith(isGridDrawer: isGrid));
  }

  Color questionIndicatorColorn(int index) {
    final question = state.modelsetDetails!.questions![index];

    if (question.isAnswered!) {
      return Colors.green;
    }
    if (!question.isVisited!) {
      return Colors.white;
    }
    if (!question.isAnswered!) {
      return Colors.orange[100]!;
    }

    return Colors.white;
  }

  int get totalQuestion => state.modelsetDetails!.questions!.length;

  int get totalAnsweredQuestion => state.modelsetDetails!.questions!
      .where((element) => element.isAnswered == true)
      .length;

  int get totalMarkedQuestion => state.modelsetDetails!.questions!
      .where((element) => element.isMarked!)
      .length;

  int get totalUnAnsweredQuestion => state.modelsetDetails!.questions!
      .where((element) => !element.isAnswered!)
      .length;

  int get totalVisitedQuestion => state.modelsetDetails!.questions!
      .where((element) => element.isVisited!)
      .length;

  int get totalNotVisitedQuestion => state.modelsetDetails!.questions!
      .where((element) => !element.isVisited!)
      .length;

  // **************** Submit Test Functionality  ****************

  void submitTest(BuildContext context) async {
    emit(state.copyWith(
      submitTestStatus: StateStatusEnum.loading,
    ));
    final submitTestRequest = SubmitTestRequest(
      questionIds:
          //List of Question Ids
          state.modelsetDetails!.questions!.map((e) => e.id).toList(),
      optionIds: state.modelsetDetails!.questions!
          .map((e) => e.selectedOption?.id)
          .toList(),
      modelsetId: state.modelsetDetails!.id,
    );
    // log(submitTestRequest);
    log(submitTestRequest.toJon().toString());

    await _examCategoryRepository.submitTest(submitTestRequest).then((value) {
      value.fold((l) {
        emit(state.copyWith(
            submitTestStatus: StateStatusEnum.error,
            submitTestError: l.message));
      }, (r) {
        emit(state.copyWith(
            submitTestStatus: StateStatusEnum.success, testResult: r));
      });
    });
  }

  //Destroy

  @override
  Future<void> close() {
    pageViewController.dispose();
    timer?.cancel();
    //  Destroy timer

    return super.close();
  }
}
