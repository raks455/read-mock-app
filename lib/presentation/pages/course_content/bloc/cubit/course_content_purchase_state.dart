part of 'course_content_purchase_cubit.dart';

class CourseContentPurchaseState {
  StateStatusEnum? purchaseStatus;
  String? purchaseError;
  String? purchaseMessage;
  PurchaseContentResponse? purchaseContentResponse;

  CourseContentPurchaseState({
    this.purchaseStatus = StateStatusEnum.initial,
    this.purchaseError,
    this.purchaseMessage,
    this.purchaseContentResponse,
  });

  CourseContentPurchaseState copyWith({
    StateStatusEnum? purchaseStatus,
    String? purchaseError,
    String? purchaseMessage,
    PurchaseContentResponse? purchaseContentResponse,
  }) {
    return CourseContentPurchaseState(
      purchaseStatus: purchaseStatus ?? this.purchaseStatus,
      purchaseError: purchaseError ?? this.purchaseError,
      purchaseMessage: purchaseMessage ?? this.purchaseMessage,
      purchaseContentResponse:
          purchaseContentResponse ?? this.purchaseContentResponse,
    );
  }
}
