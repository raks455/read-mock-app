import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/core/utils/functions.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';
import 'package:readmock/presentation/widgets/free_tag.dart';
import 'package:readmock/presentation/widgets/horizontal_line.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/dynamic_links/dynamic_link_service.dart';
import '../../../../domain/model/notice.dart';

class NoticeDetailsScreen extends StatelessWidget {
  const NoticeDetailsScreen({
    Key? key,
    required this.notice,
  }) : super(key: key);

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      contentPadding: EdgeInsets.zero,
      appBar: AppBar(
        title: const Text('Article', style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.grey),
            onPressed: () async {
              var link = await DynamicLinkService.generateDynamicLink(
                title: notice.title!,
                description: notice.description!,
                imageUrl: notice.thumbnail ??
                    'https://gyankala.pythonanywhere.com/media/category/images/loksea_4wq4CzA.png',
                time: notice.createdAt!.toIso8601String(),
              );
              log(link.toString());

              Share.share(
                "Check out this Notice: ${link.toString()}",
              );
            },
          ),
          const SizedBox(
            width: 8,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    //icon and date
                    const Icon(
                      Icons.access_time,
                      size: 24,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatTimeDifference(notice.createdAt!),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const Spacer(),

                    //Like icon
                    const SizedBox(width: 8),
                    const FreeTag()
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                children: [
                  Text(notice.title!, style: AppTextStyle.h3TitleTextStyle()),
                  const SizedBox(height: 16),

                  Text(notice.description!,
                      style: AppTextStyle.h3TitleTextStyle()),
                  const SizedBox(height: 12),

                  //Coomment(O5) make comment list

                  //html widget
                  HtmlWidget(
                    notice.content!,
                    textStyle: AppTextStyle.h4TitleTextStyle(),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class TagWidget extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;

  const TagWidget({
    required this.text,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class CommentWidget extends StatelessWidget {
  final String userName;
  final String comment;
  final String postedTime;

  const CommentWidget({
    required this.userName,
    required this.comment,
    required this.postedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(color: Colors.white, boxShadow: []),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/icons/blog.png'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '04 june 2023 12:00 PM',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  comment,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
