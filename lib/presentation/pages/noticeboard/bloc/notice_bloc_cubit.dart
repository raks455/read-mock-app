import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/domain/model/pagination.dart';

import '../../../../core/di/locator.dart';
import '../../../../domain/model/notice.dart';
import '../../../../domain/repository/exam_repository.dart';

part 'notice_bloc_state.dart';

class NoticeBlocCubit extends Cubit<NoticeBlocState> {
  NoticeBlocCubit() : super(NoticeBlocState());

  ExamCategoryRepository examCategoryRepository =
      getInstance<ExamCategoryRepository>();
  void getNoticeList() async {
    emit(state.copyWith(noticeStatus: StateStatusEnum.loading));
    final noticeList = await examCategoryRepository.getNoticeList();

    noticeList.fold(
        (fail) => emit(state.copyWith(
            noticeStatus: StateStatusEnum.error, error: fail.message)), (data) {
      log("noticeList: ${data!.notices!.length}");

      emit(state.copyWith(
          notices: data.notices!,
          pagination: data.pagination,
          noticeStatus: StateStatusEnum.success));
    });
  }
}
