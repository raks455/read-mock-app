part of 'notice_bloc_cubit.dart';

class NoticeBlocState {
  StateStatusEnum? noticeStatus;
  Pagination? pagination;
  List<Notice>? notices;
  String? error;

  NoticeBlocState(
      {this.pagination,
      this.notices,
      this.error,
      this.noticeStatus = StateStatusEnum.initial});

  NoticeBlocState copyWith({
    Pagination? pagination,
    List<Notice>? notices,
    String? error,
    StateStatusEnum? noticeStatus,
  }) {
    return NoticeBlocState(
      pagination: pagination ?? this.pagination,
      notices: notices ?? this.notices,
      error: error ?? this.error,
      noticeStatus: noticeStatus ?? this.noticeStatus,
    );
  }
}
