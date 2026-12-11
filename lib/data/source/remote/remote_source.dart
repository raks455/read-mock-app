import 'package:readmock/data/request/forgot_password_request.dart';
import 'package:readmock/data/request/submit_test_request.dart';
import 'package:readmock/data/response/notice_response.dart';

import 'package:readmock/domain/model/category_details.dart';
import 'package:readmock/domain/model/test_result.dart';

import '../../../domain/model/category.dart';
import '../../../domain/model/course_content.dart';
import '../../../domain/model/modelset.dart';
import '../../../domain/model/modelset_details.dart';
import '../../request/login_request.dart';
import '../../request/purchase_request.dart';
import '../../request/register.request.dart';
import '../../response/login_response.dart';
import '../../response/purchase_content_response.dart';

abstract class RemoteSource {
  Future<LoginResponse> getProfile();

  Future<LoginResponse> login(LoginRequest loginRequest);

  Future<LoginResponse> register(RegisterRequest loginRequest);

  Future<String> forgotPassword(ForgotPasswordRequest forgotPasswordRequest);

  Future<String> verifyOtp(ForgotPasswordRequest forgotPasswordRequest);

  Future<String> resetPassword(ForgotPasswordRequest forgotPasswordRequest);

  Future<List<ExamCategory>?> getCategories();

  Future<CategoryDetails> getCategoryDetails(int id);

  Future<bool> changeMainCategory(int id);

  Future<NoticeResponse> getNoticeList();

  Future<List<CourseContent>?> getCourseContent(int id);

  // view pdf
  Future<dynamic> viewPdf(int id);

  Future<PurchaseContentResponse> purchaseContent(
      PurchaseRequest purchaseRequest);

  Future<List<ModelSetBundle>> getModelSetBundle(int categoryId);

  //Test Activity

  Future<List<ModelSet>> getTestActivity(int categoryId);

  Future<PurchaseContentResponse> purchaseBundle(
      PurchaseRequest purchaseRequest);

  Future<ModelSetDetails> getModelSetDetails(int id);

  Future<TestResult> submitTest(SubmitTestRequest submitTestRequest);
}
