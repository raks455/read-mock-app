part of 'home_cubit.dart';

class HomeState {
  HomeState({
    this.category,
    this.examCategory,
    this.categoryDetails,
    this.noticeList,
  });

  List<String>? category;
  ExamCategory? examCategory;
  CategoryDetails? categoryDetails;
  List<Notice>? noticeList;

  HomeState copyWith({
    List<String>? category,
    ExamCategory? examCategory,
    CategoryDetails? categoryDetails,
    List<Notice>? noticeList,
  }) {
    return HomeState(
        category: category ?? this.category,
        examCategory: examCategory ?? this.examCategory,
        categoryDetails: categoryDetails ?? this.categoryDetails,
        noticeList: noticeList ?? this.noticeList);
  }
}
