import 'package:readmock/domain/model/pagination.dart';

import '../../domain/model/notice.dart';

class NoticeResponse {
  Pagination? pagination;
  List<Notice>? notices;

  NoticeResponse({this.pagination, this.notices});

  factory NoticeResponse.fromJson(Map<String, dynamic> json) {
    return NoticeResponse(
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
      notices: json['data'] != null
          ? (json['data'] as List).map((i) => Notice.fromJson(i)).toList()
          : null,
    );
  }
}
