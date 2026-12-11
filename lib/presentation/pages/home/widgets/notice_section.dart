import 'package:flutter/material.dart';
import 'package:readmock/domain/model/notice.dart';

import '../../../../config/app_text_styles.dart';
import '../../../../core/resources/styles_manager.dart';
import '../../../widgets/free_tag.dart';
import '../../../widgets/news_card.dart';

class NoticeSection extends StatelessWidget {
  const NoticeSection({
    super.key,
    required this.notices,
  });

  final List<Notice> notices;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Scrollbar(
        child: PageView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: notices.length,
            itemBuilder: (context, index) {
              return NewsCard(notice: notices[index]);
            }),
      ),
    );
  }
}
