import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/di/locator.dart';
import '../../../../core/utils/local_prefs.dart';
import '../../../../domain/model/category.dart';
import '../../../../domain/model/category_details.dart';
import '../../../../domain/model/notice.dart';
import '../../../../domain/repository/exam_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState());

  ExamCategoryRepository examCategoryRepository =
      getInstance<ExamCategoryRepository>();

  void getCategories() async {
    var list = await getInstance<LocalPrefs>().getCategory();
    var category = await getInstance<LocalPrefs>().getExamCategory();

    emit(state.copyWith(category: list, examCategory: category));
  }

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

  //************************Get notice list**************************//

  void getNoticeList() async {
    final noticeList = await examCategoryRepository.getNoticeList();

    noticeList.fold((fail) => null, (data) {
      log("noticeList: ${data!.notices!.length}");

      emit(state.copyWith(noticeList: data.notices!));
    });
  }

  void resetAndRefresh() {
    emit(state.copyWith(
        categoryDetails: CategoryDetails.empty(),
        noticeList: [],
        category: []));

    log("resetAndRefresh: ${state.category} ${state.examCategory} ${state.categoryDetails} ${state.noticeList}");

    getCategories();
    getCategoryDetails();
    getNoticeList();
  }
}
