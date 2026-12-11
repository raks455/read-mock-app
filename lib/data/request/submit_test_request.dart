class SubmitTestRequest {
  List<int?> questionIds;
  int? modelsetId;
  List<int?> optionIds;

  SubmitTestRequest({
    required this.questionIds,
    this.modelsetId,
    required this.optionIds,
  });

  toJon() {
    return {
      "question_ids": questionIds,
      "model_set_id": modelsetId,
      "option_ids": optionIds,
    };
  }
}
