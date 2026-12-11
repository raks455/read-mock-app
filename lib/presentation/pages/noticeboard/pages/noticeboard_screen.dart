import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:readmock/core/resources/styles_manager.dart';
import 'package:readmock/presentation/pages/noticeboard/bloc/notice_bloc_cubit.dart';
import 'package:readmock/presentation/pages/noticeboard/pages/notice_details_screen.dart';
import 'package:readmock/presentation/pages/noticeboard/pages/select_category.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';
import 'package:readmock/presentation/widgets/news_card.dart';
import 'package:readmock/presentation/widgets/not_found.dart';

import '../../../../constant/enum.dart';

class NoticeboardScreen extends StatefulWidget {
  NoticeboardScreen({Key? key, this.isAppbar = false}) : super(key: key);

  bool? isAppbar;

  @override
  State<NoticeboardScreen> createState() => _NoticeboardScreenState();
}

class _NoticeboardScreenState extends State<NoticeboardScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<NoticeBlocCubit>().getNoticeList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        contentPadding: EdgeInsets.zero,
        appBar: widget.isAppbar!
            ? AppBar(
                title: Text('Noticeboard',
                    style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black)),
                elevation: 0,
              )
            : null,
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<NoticeBlocCubit>().getNoticeList();
          },
          child: Column(
            children: [
              //Search box
              _searchBox(),
              const SizedBox(
                height: 8,
              ),

              // _selectCategory(context),

              BlocBuilder<NoticeBlocCubit, NoticeBlocState>(
                  builder: (context, state) {
                if (state.noticeStatus == StateStatusEnum.loading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state.noticeStatus == StateStatusEnum.error) {
                  return Center(child: Text(state.error!));
                }

                if (state.noticeStatus == StateStatusEnum.success) {
                  return state.notices!.isEmpty
                      ? NotFound(titile: 'No notices found')
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: state.notices!.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: NewsCard(notice: state.notices![index]),
                            );
                          },
                        );
                }

                return Container();
              })

              // // notice card
              // ...List.generate(
              //     6,
              //     (index) => InkWell(
              //           onTap: () {
              //             Navigator.push(
              //                 context,
              //                 MaterialPageRoute(
              //                     builder: (context) =>
              //                         NoticeDetailsScreen()));
              //           },
              //           child: Container(
              //             margin: EdgeInsets.only(bottom: 8),
              //             decoration: BoxDecoration(
              //               color: Colors.white,
              //               boxShadow: [
              //                 BoxShadow(
              //                   color: Colors.grey.shade300,
              //                   blurRadius: 5,
              //                   spreadRadius: 1,
              //                 ),
              //               ],
              //               borderRadius: BorderRadius.circular(8),
              //             ),
              //             padding: const EdgeInsets.all(16.0),
              //             child: Column(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Text(
              //                   'Notice Title',
              //                   style: TextStyle(
              //                     fontSize: 18,
              //                   ),
              //                 ),
              //                 SizedBox(height: 8),
              //                 Row(
              //                   children: const [
              //                     //icon of time

              //                     Icon(
              //                       Icons.access_time,
              //                       size: 16,
              //                       color: Colors.grey,
              //                     ),
              //                     SizedBox(width: 8),
              //                     Text(
              //                       'Posted on: 2023',
              //                       style: TextStyle(
              //                         fontSize: 14,
              //                         color: Colors.grey,
              //                       ),
              //                     ),
              //                   ],
              //                 ),

              //                 SizedBox(height: 8),
              //                 // Description
              //                 const Text(
              //                   'Discuss about the new feature to add in readmock   discuss about the new feature to add in readmockdfdfd=  fdf',
              //                   maxLines: 2,
              //                   style: TextStyle(
              //                     fontSize: 14,
              //                     color: Colors.black54,
              //                   ),
              //                 ),
              //                 SizedBox(height: 12),
              //                 Wrap(
              //                   spacing: 6,
              //                   runSpacing: 4,
              //                   children: [
              //                     TagWidget(
              //                       text: 'Result',
              //                       color: Colors.blue,
              //                       textColor: Colors.blue,
              //                     ),
              //                     TagWidget(
              //                       text: 'Schedule',
              //                       color: Colors.green,
              //                       textColor: Colors.green,
              //                     ),
              //                     // Add other tags as needed
              //                   ],
              //                 ),
              //               ],
              //             ),
              //           ),
              //         )
            ],
          ),
        ));
  }

  Widget noticeCardWidget(
      String title, String userName, String postedTime, String description) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(
                Icons.person,
                size: 16,
                color: Colors.grey,
              ),
              SizedBox(width: 4),
              Text(
                userName,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.access_time,
                size: 16,
                color: Colors.grey,
              ),
              SizedBox(width: 4),
              Text(
                postedTime,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Icon(Icons.search),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Search for a notice'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selectCategory(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Notices',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        InkWell(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => SelectCategory()));
          },
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Select Category',
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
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
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
