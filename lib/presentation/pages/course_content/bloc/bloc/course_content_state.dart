part of 'course_content_cubit.dart';

class CourseContentState {
  StateStatusEnum? contentStatus;
  String? contentError;
  List<CourseContent>? courseContentList;
  dynamic pdfContent;
  StateStatusEnum? pdfStatus;

  ExamCategory? examCategory;

  CourseContentState({
    this.contentStatus = StateStatusEnum.initial,
    this.contentError,
    this.courseContentList,
    this.pdfContent,
    this.pdfStatus = StateStatusEnum.initial,
    this.examCategory,
  });

  CourseContentState copyWith({
    StateStatusEnum? contentStatus,
    String? contentError,
    List<CourseContent>? courseContentList,
    dynamic pdfContent,
    StateStatusEnum? pdfStatus,
    ExamCategory? examCategory,
  }) {
    return CourseContentState(
      contentStatus: contentStatus ?? this.contentStatus,
      contentError: contentError ?? this.contentError,
      courseContentList: courseContentList ?? this.courseContentList,
      pdfContent: pdfContent ?? this.pdfContent,
      pdfStatus: pdfStatus ?? this.pdfStatus,
      examCategory: examCategory ?? this.examCategory,
    );
  }
}
