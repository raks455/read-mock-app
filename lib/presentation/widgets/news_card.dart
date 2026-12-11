import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:readmock/domain/model/notice.dart';
import 'package:readmock/presentation/widgets/free_tag.dart';
import 'package:share_plus/share_plus.dart';

import '../../config/app_text_styles.dart';
import '../../core/dynamic_links/dynamic_link_service.dart';
import '../../core/resources/styles_manager.dart';
import '../../core/utils/functions.dart';
import '../pages/noticeboard/pages/notice_details_screen.dart';

class NewsCard extends StatelessWidget {
  NewsCard({
    super.key,
    required this.notice,
    this.onPress,
  });

  Notice notice;
  VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => NoticeDetailsScreen(notice: notice)));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade100,
                blurRadius: 5,
                offset: const Offset(0, 5),
              ),
            ],
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      notice.title!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  // Align(alignment: Alignment.topRight, child: FreeTag())
                ],
              ),
              const SizedBox(
                height: 6,
              ),
              Text(notice.description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.h5TitleTextStyle()
                      .copyWith(color: Colors.grey.shade600)),
              Container(
                height: 60,
                child: Row(
                  children: [
                    Row(
                      children: [
                        //timer icon
                        Icon(Icons.watch_later_outlined,
                            size: 24, color: Colors.grey.shade600),
                        const SizedBox(
                          width: 6,
                        ),

                        Text(formatTimeDifference(notice.createdAt!),
                            style: getMediumStyle()),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                        onPressed: () async {
                          var link =
                              await DynamicLinkService.generateDynamicLink(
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
                        icon: Icon(Icons.share_outlined)),
                    const SizedBox(
                      width: 6,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
