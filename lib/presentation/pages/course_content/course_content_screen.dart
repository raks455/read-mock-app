import 'dart:math';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/app_decoration.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/core/resources/assets_manager.dart';
import 'package:readmock/core/utils/colors.dart';
import 'package:readmock/core/utils/dialog_utils.dart';
import 'package:readmock/domain/model/purchase_data.dart';
import 'package:readmock/presentation/pages/course_content/purchase_screen.dart';
import 'package:readmock/presentation/pages/course_content/widget/pdf_viewer_page.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';
import 'package:readmock/presentation/widgets/not_found.dart';

import 'bloc/bloc/course_content_cubit.dart';

class CourseContentScreen extends StatefulWidget {
  CourseContentScreen({super.key});

  @override
  State<CourseContentScreen> createState() => _CourseContentScreenState();
}

class _CourseContentScreenState extends State<CourseContentScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    tabController = TabController(length: 2, vsync: this);
    context.read<CourseContentCubit>().getCourseContent();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(
        title: const Text("Course Content"),
      ),
      body:
          //using CourseContentCubit
          // blocBuilder
          BlocListener<CourseContentCubit, CourseContentState>(
        listener: (context, state) {
          if (state.pdfStatus == StateStatusEnum.success) {
            //navigate to pdf viewer
            // Navigator.of(context).push(MaterialPageRoute(
            //     builder: (context) => PDFViewerPage(
            //           pdfContent: state.pdfContent,
            //         )));
          }
        },
        child: BlocBuilder<CourseContentCubit, CourseContentState>(
          builder: (context, state) {
            if (state.contentStatus == StateStatusEnum.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.contentStatus == StateStatusEnum.success) {
              var notes = state.courseContentList!
                  .where((element) => element.contentType == "Note")
                  .toList();
              var videos = state.courseContentList!
                  .where((element) => element.contentType == "Video")
                  .toList();

              return Column(
                children: [
                  //Text NAme of the course

                  TabBar(
                      controller: tabController,
                      indicator: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black,
                            width: 3,
                          ),
                        ),
                      ),
                      dividerColor: Colors.black,
                      labelColor: Colors.black,
                      indicatorColor: Colors.red,
                      labelStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      tabs: [
                        Tab(
                          text: "Notes",
                        ),
                        Tab(
                          text: "Videos",
                        ),
                      ]),

                  SizedBox(
                    height: 16,
                  ),

                  Expanded(
                    child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: tabController,
                      children: [
                        //Notes

                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: notes.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                if (notes[index].isPurchased == false) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => PurchaseScreen(
                                                purchaseData: PurchaseData(
                                                    bundleMetaData:
                                                        notes[index].meta,
                                                    type: 'content',
                                                    id: state.examCategory!.id,
                                                    title: state
                                                        .examCategory!.title,
                                                    price: notes
                                                        .map((e) => e.price!)
                                                        .reduce((value,
                                                                element) =>
                                                            value + element),
                                                    description:
                                                        '${notes.length} PDF'),
                                              )));
                                } else {
                                  //view pdf
                                  // context
                                  //     .read<CourseContentCubit>()
                                  //     .viewPdf(notes[index].id!);

                                  Navigator.of(context).push(
                                      MaterialPageRoute(builder: (context) {
                                    return PDFViewer(
                                      courseContent: notes[index],
                                    );
                                  }));
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration:
                                    AppDecoration.outlineBlack9001e.copyWith(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  leading: notes[index].thumbnail != null
                                      ? Image.network(
                                          notes[index].thumbnail!,
                                          fit: BoxFit.cover,
                                          height: 80,
                                          width: 80,
                                        )
                                      : Placeholder(),
                                  title: Text(
                                    notes[index].title!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        Theme.of(context).textTheme.labelMedium,
                                  ),
                                  subtitle: Text(
                                    notes[index].details!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        Theme.of(context).textTheme.labelSmall,
                                  ),

                                  //luck icon
                                  trailing: notes[index].isPurchased == false
                                      ? const Icon(
                                          Icons.lock_rounded,
                                          color: Colors.grey,
                                        )
                                      : Transform.rotate(
                                          angle: pi / 8,
                                          child: Icon(
                                            Icons.lock_open_rounded,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                          ),
                                        ),
                                ),
                              ),
                            );
                          },
                        ),

                        //Videos
                        videos.isNotEmpty
                            ? ListView.builder(
                                itemCount: videos.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    title: Text("Video $index"),
                                  );
                                },
                              )
                            : const Center(child: Text("No Videos")),
                      ],
                    ),
                  ),
                ],
              );
            } else if (state.contentStatus == StateStatusEnum.error) {
              return NotFound(titile: "No Content Found");
            } else {
              return const Center(child: Text("Empty"));
            }
          },
        ),
      ),
    );
  }
}
