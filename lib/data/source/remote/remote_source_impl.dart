import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:http_parser/http_parser.dart';
import 'package:readmock/data/request/submit_test_request.dart';
import 'package:readmock/domain/model/modelset_details.dart';
import 'package:readmock/domain/model/test_result.dart';

import '../../../core/errors/exceptions.dart';
import '../../../domain/model/category.dart';
import '../../../domain/model/category_details.dart';
import '../../../domain/model/course_content.dart';
import '../../../domain/model/modelset.dart';
import '../../request/forgot_password_request.dart';
import '../../request/login_request.dart';
import '../../request/purchase_request.dart';
import '../../request/register.request.dart';
import '../../response/login_response.dart';
import '../../response/notice_response.dart';
import '../../response/purchase_content_response.dart';
import 'remote_source.dart';

class RemoteSourceImpl implements RemoteSource {
  final Dio _dio;

  RemoteSourceImpl(this._dio);

  @override
  Future<LoginResponse> getProfile() async {
    try {
      final response = await _dio.get(
        'account/get-current-user/',
      );

      return LoginResponse.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    try {
      final response = await _dio.post(
        'account/login/',
        data: loginRequest.toJson(),
      );

      return LoginResponse.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<LoginResponse> register(RegisterRequest loginRequest) async {
    try {
      final response = await _dio.post(
        'account/register/',
        data: loginRequest.toJson(),
      );

      return LoginResponse.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      final response = await _dio.post(
        'account/forgot-password/',
        data: forgotPasswordRequest.toJson(),
      );

      return response.data['data']['detail'];
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> verifyOtp(ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      final response = await _dio.post(
        'account/verify-otp/',
        data: forgotPasswordRequest.toJson(),
      );

      return 'success';
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> resetPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      final response = await _dio.post(
        'account/reset-password',
        data: forgotPasswordRequest.toJson(),
      );

      return 'success';
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<ExamCategory>?> getCategories() async {
    try {
      final response = await _dio.get(
        'exam/category-list/',
      );

      return (response.data['data'] as List)
          .map<ExamCategory>((e) => ExamCategory.fromJson(e))
          .toList();
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CategoryDetails> getCategoryDetails(int id) async {
    try {
      final response = await _dio.get(
        'exam/category-detail/$id',
      );

      return CategoryDetails.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<bool> changeMainCategory(int id) async {
    try {
      final response = await _dio.patch(
        'notice/subscribe-main/',
        data: {
          'category_id': id,
        },
      );

      return true;
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<NoticeResponse> getNoticeList() async {
    try {
      final response = await _dio.get(
        'notice/get-notices/',
      );

      return NoticeResponse.fromJson(response.data);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<CourseContent>?> getCourseContent(int id) async {
    try {
      final response = await _dio.get(
        'exam/content/$id',
      );

      return (response.data['data'] as List)
          .map<CourseContent>((e) => CourseContent.fromJson(e))
          .toList();
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future viewPdf(int id) async {
    try {
      final response = await _dio.get('exam/content-view/$id',
          options: Options(responseType: ResponseType.bytes));

      if (response.statusCode == 200) {
        return Uint8List.fromList(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch PDF');
      }
    } on DioError catch (e) {
      throw ServerException(message: 'Error: ${e.toString()}');
    }
  }

  @override
  Future<PurchaseContentResponse> purchaseContent(
      PurchaseRequest purchaseRequest) async {
    log(purchaseRequest.categoryId.toString());
    log(purchaseRequest.image.path);
    try {
      var image = await MultipartFile.fromFile(purchaseRequest.image.path,
          filename: purchaseRequest.image.path.split('/').last,
          contentType: MediaType('image', 'jpeg'));
      FormData formData = FormData.fromMap({
        ...purchaseRequest.toJson(),
      });
      formData.files.add(MapEntry('voucher', image));

      final response = await _dio.post(
        'exam/purchase/${purchaseRequest.type}/${purchaseRequest.categoryId}/',
        data: formData,
      );
      log(response.realUri.toString());

      return PurchaseContentResponse.fromJson(response.data);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<ModelSetBundle>> getModelSetBundle(int categoryId) async {
    try {
      final response = await _dio.get(
        'exam/modelsetbundle/$categoryId',
      );

      return (response.data['data'] as List)
          .map<ModelSetBundle>((e) => ModelSetBundle.fromJson(e))
          .toList();
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<ModelSet>> getTestActivity(int categoryId) async {
    try {
      final response = await _dio.get(
        'exam/test-activity/$categoryId',
      );

      return (response.data['data'] as List)
          .map<ModelSet>((e) => ModelSet.fromJson(e))
          .toList();
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<PurchaseContentResponse> purchaseBundle(
      PurchaseRequest purchaseRequest) async {
    //Same as purchaseContent
    log(purchaseRequest.categoryId.toString());
    log(purchaseRequest.image.path);
    try {
      var image = await MultipartFile.fromFile(purchaseRequest.image.path,
          filename: purchaseRequest.image.path.split('/').last,
          contentType: MediaType('image', 'jpeg'));
      FormData formData = FormData.fromMap({
        ...purchaseRequest.toJson(),
      });
      formData.files.add(MapEntry('voucher', image));

      final response = await _dio.post(
        'exam/purchase/${purchaseRequest.type}/${purchaseRequest.categoryId}/',
        data: formData,
      );
      log(response.realUri.toString());

      return PurchaseContentResponse.fromJson(response.data);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ModelSetDetails> getModelSetDetails(int id) async {
    try {
      final response = await _dio.get(
        'exam/modelset/detail/$id',
      );

      return ModelSetDetails.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<TestResult> submitTest(SubmitTestRequest submitTestRequest) async {
    try {
      final response = await _dio.post(
        'exam/testresponse/create/',
        data: submitTestRequest.toJon(),
      );

      return TestResult.fromJson(response.data['data']);
    } on Exception catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
