import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/core/di/locator.dart';
import 'package:readmock/core/utils/dialog_utils.dart';
import 'package:readmock/core/utils/local_prefs.dart';
import 'package:readmock/domain/model/category.dart';
import 'package:readmock/domain/model/category_details.dart';
import 'package:readmock/domain/model/notice.dart';
import 'package:readmock/domain/repository/exam_repository.dart';
import 'package:readmock/presentation/pages/home/home_bloc/home_cubit.dart';

part 'landing_state.dart';

class LandingCubit extends Cubit<LandingState> {
  LandingCubit() : super(LandingState());

  ExamCategoryRepository examCategoryRepository =
      getInstance<ExamCategoryRepository>();

  void getCategories() async {
    final categoryData = await getInstance<LocalPrefs>().getExamCategory();
    log("categoryData: $categoryData");

    emit(state.copyWith(examCategory: categoryData));

    emit(state.copyWith(category: [
      state.examCategory!.id.toString(),
      state.examCategory!.title!
    ]));
  }

  void selectCategory(ExamCategory examCategory) {
    emit(state.copyWith(examCategory: examCategory));
  }

  //Select category and save to local

  Future<void> setCateogry(BuildContext context) async {
    List<String> categoryId = [
      state.examCategory!.id.toString(),
      state.examCategory!.title!
    ];

    DialogUtils.buildLoadingDialog(context, title: "Please wait...");

    var res = await examCategoryRepository
        .patchCategoryDetails(state.examCategory!.id!);

    if (res.isRight()) {
      getInstance<LocalPrefs>().saveCategory(categoryId);
      getInstance<LocalPrefs>().saveExamCategory(state.examCategory!);
      emit(state.copyWith(category: categoryId));
      emit(state.copyWith(categoryDetails: null, noticeList: null));

      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRouter.landing, (route) => false);
      getInstance<HomeCubit>().resetAndRefresh();
    } else {
      Navigator.pop(context);
      DialogUtils.buildErrorMessageDialog(context,
          title: 'Error',
          message: res.fold(
            (l) => l.message,
            (r) => "Some error occured",
          ), onClose: () {
        Navigator.pop(context);
      });
    }
  }

  //************************Get category details**************************/

  void getCategoryDetails() async {
    final categoryData = await getInstance<LocalPrefs>().getExamCategory();
    log("categoryData: $categoryData");

    emit(state.copyWith(examCategory: categoryData));

    emit(state.copyWith(category: [
      state.examCategory!.id.toString(),
      state.examCategory!.title!
    ]));

    if (categoryData != null) {
      final categoryDetails =
          await examCategoryRepository.getCategoryDetails(categoryData.id!);

      //with failer and success

      categoryDetails.fold((l) => null, (r) {
        log("categoryDetails: ${r.toJson()}");
        emit(state.copyWith(categoryDetails: r));
      });
    }
  }

  //************************Get notice list**************************/

  void getNoticeList() async {
    final noticeList = await examCategoryRepository.getNoticeList();

    noticeList.fold((fail) => null, (data) {
      log("noticeList: ${data!.notices!.length}");
      emit(state.copyWith(noticeList: data.notices!));
    });
  }
}
