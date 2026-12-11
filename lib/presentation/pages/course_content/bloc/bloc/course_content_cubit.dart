import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/core/di/locator.dart';
import 'package:readmock/core/utils/local_prefs.dart';
import 'package:readmock/data/repositories/exam_category_impl.dart';
import 'package:readmock/domain/model/category.dart';
import 'package:readmock/domain/repository/exam_repository.dart';

import '../../../../../domain/model/course_content.dart';

part 'course_content_state.dart';

class CourseContentCubit extends Cubit<CourseContentState> {
  final ExamCategoryRepository _examCategoryRepo;

  CourseContentCubit(
    this._examCategoryRepo,
  ) : super(CourseContentState());

//get Content
  Future<void> getCourseContent() async {
    var category = await getInstance<LocalPrefs>().getExamCategory();
    // if ther category from this is not same to state category
    // if (state.examCategory == null || state.examCategory!.id != category!.id) {
    emit(state.copyWith(
      contentStatus: StateStatusEnum.loading,
      examCategory: category,
    ));
    emit(state.copyWith(contentStatus: StateStatusEnum.loading));
    emit(state.copyWith(examCategory: category));

    final response = await _examCategoryRepo.getCourseContent(category!.id!);
    response.fold(
      (l) => emit(state.copyWith(
        contentStatus: StateStatusEnum.error,
        contentError: l.message,
      )),
      (r) => emit(state.copyWith(
        contentStatus: StateStatusEnum.success,
        courseContentList: r,
      )),
    );
  }

  //refresh Cource Content
  Future<void> refreshCourseContent() async {
    emit(state.copyWith(contentStatus: StateStatusEnum.loading));
    final response =
        await _examCategoryRepo.getCourseContent(state.examCategory!.id!);
    response.fold(
      (l) => emit(state.copyWith(
        contentStatus: StateStatusEnum.error,
        contentError: l.message,
      )),
      (r) => emit(state.copyWith(
        contentStatus: StateStatusEnum.success,
        courseContentList: r,
      )),
    );
  }

  //view pdf
  Future<void> viewPdf(int id) async {
    emit(state.copyWith(pdfStatus: StateStatusEnum.loading));

    final response = await _examCategoryRepo.viewPdf(id);
    response.fold(
      (l) => emit(state.copyWith(
        pdfStatus: StateStatusEnum.error,
        contentError: l.message,
      )),
      (r) => emit(state.copyWith(
        pdfStatus: StateStatusEnum.success,
        pdfContent: r,
      )),
    );
  }
}
