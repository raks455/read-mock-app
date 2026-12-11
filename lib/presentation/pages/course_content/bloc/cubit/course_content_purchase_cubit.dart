import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:readmock/data/repositories/exam_category_impl.dart';
import 'package:readmock/data/request/purchase_request.dart';
import 'package:readmock/data/response/purchase_content_response.dart';
import 'package:readmock/domain/repository/exam_repository.dart';

import '../../../../../constant/enum.dart';

part 'course_content_purchase_state.dart';

class CourseContentPurchaseCubit extends Cubit<CourseContentPurchaseState> {
  final ExamCategoryRepository _examRepo;
  CourseContentPurchaseCubit(
    this._examRepo,
  ) : super(CourseContentPurchaseState());

  //fullName, email , mobile, address , image
  final fullnameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final imageController = TextEditingController();

  void purchaseContent(PurchaseRequest request) async {
    emit(state.copyWith(purchaseStatus: StateStatusEnum.loading));
    var response = await _examRepo.purchaseContent(request);

    response.fold((l) {
      log(l.message);
      emit(state.copyWith(
          purchaseStatus: StateStatusEnum.error, purchaseError: l.message));
    }, (r) {
      emit(state.copyWith(
          purchaseStatus: StateStatusEnum.success, purchaseContentResponse: r));
    });
  }

  //Purchase nodeBundle

  void purchaseBundle(PurchaseRequest request) async {
    emit(state.copyWith(purchaseStatus: StateStatusEnum.loading));
    var response = await _examRepo.purchaseBundle(request);

    response.fold((l) {
      log(l.message);
      emit(state.copyWith(
          purchaseStatus: StateStatusEnum.error, purchaseError: l.message));
    }, (r) {
      emit(state.copyWith(
          purchaseStatus: StateStatusEnum.success, purchaseContentResponse: r));
    });
  }

  void clear() {
    emit(state.copyWith(
        purchaseStatus: StateStatusEnum.initial, purchaseError: null));
  }
}
