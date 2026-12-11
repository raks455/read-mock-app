import 'package:readmock/data/response/notice_response.dart';
import 'package:readmock/domain/model/category_details.dart';
import 'package:readmock/domain/model/modelset_details.dart';
import 'package:readmock/domain/model/test_result.dart';

import '../../constant/config.dart';
import '../../data/request/purchase_request.dart';
import '../../data/request/submit_test_request.dart';
import '../../data/response/purchase_content_response.dart';
import '../model/category.dart';
import '../model/course_content.dart';
import '../model/modelset.dart';
import '../model/notice.dart';

abstract class ExamCategoryRepository {
  EitherData<List<ExamCategory>?> getExamCategories();

  EitherData<CategoryDetails> getCategoryDetails(int id);

  //patch Category
  EitherData<bool> patchCategoryDetails(int id);

  //Notice list
  EitherData<NoticeResponse?> getNoticeList();

  //Course Content
  EitherData<List<CourseContent>?> getCourseContent(int id);

  EitherData<dynamic> viewPdf(int id);

  EitherData<PurchaseContentResponse> purchaseContent(
      PurchaseRequest purchaseRequest);

  EitherData<List<ModelSetBundle>> getModelSetBundle(int categoryId);

  //Test Activity

  EitherData<List<ModelSet>> getTestActivity(int categoryId);

  EitherData<PurchaseContentResponse> purchaseBundle(
      PurchaseRequest purchaseRequest);

  EitherData<ModelSetDetails> getModelSetDetails(int id);

  EitherData<TestResult> submitTest(SubmitTestRequest submitTestRequest);
}
