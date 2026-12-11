part of 'landing_cubit.dart';

class LandingState {
  List<String>? category;

  ExamCategory? examCategory;

  CategoryDetails? categoryDetails;

  List<Notice>? noticeList;

  LandingState(
      {this.category,
      this.examCategory,
      this.categoryDetails,
      this.noticeList});

  LandingState copyWith({
    List<String>? category,
    ExamCategory? examCategory,
    CategoryDetails? categoryDetails,
    List<Notice>? noticeList,
  }) {
    return LandingState(
      category: category ?? this.category,
      examCategory: examCategory ?? this.examCategory,
      categoryDetails: categoryDetails ?? this.categoryDetails,
      noticeList: noticeList ?? this.noticeList,
    );
  }
}
