import 'package:dartz/dartz.dart';
import 'package:readmock/data/request/purchase_request.dart';
import 'package:readmock/data/request/submit_test_request.dart';
import 'package:readmock/data/response/notice_response.dart';
import 'package:readmock/data/response/purchase_content_response.dart';
import 'package:readmock/domain/model/category.dart';
import 'package:readmock/constant/config.dart';
import 'package:readmock/domain/model/category_details.dart';
import 'package:readmock/domain/model/course_content.dart';
import 'package:readmock/domain/model/modelset_details.dart';
import 'package:readmock/domain/model/test_result.dart';
import 'package:readmock/domain/repository/exam_repository.dart';

import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';
import '../../core/networks/network_info.dart';
import '../../domain/model/modelset.dart';
import '../source/remote/remote_source.dart';

class ExamCategoryImpl implements ExamCategoryRepository {
  final RemoteSource _remoteSource;
  final NetworkInfo _networkInfo;

  ExamCategoryImpl(this._remoteSource, this._networkInfo);
  @override
  EitherData<List<ExamCategory>?> getExamCategories() async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getCategories();
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<CategoryDetails> getCategoryDetails(int id) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getCategoryDetails(id);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<bool> patchCategoryDetails(int id) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.changeMainCategory(id);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<NoticeResponse> getNoticeList() async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getNoticeList();
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<List<CourseContent>?> getCourseContent(int id) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getCourseContent(id);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData viewPdf(int id) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.viewPdf(id);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<PurchaseContentResponse> purchaseContent(
      PurchaseRequest purchaseRequest) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.purchaseContent(purchaseRequest);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<List<ModelSetBundle>> getModelSetBundle(int categoryId) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getModelSetBundle(categoryId);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<List<ModelSet>> getTestActivity(int categoryId) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getTestActivity(categoryId);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<PurchaseContentResponse> purchaseBundle(
      PurchaseRequest purchaseRequest) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.purchaseBundle(purchaseRequest);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<ModelSetDetails> getModelSetDetails(int id) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getModelSetDetails(id);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<TestResult> submitTest(SubmitTestRequest submitTestRequest) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.submitTest(submitTestRequest);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }
}
