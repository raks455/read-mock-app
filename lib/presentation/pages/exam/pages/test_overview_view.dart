import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:readmock/config/app_theme.dart';
import 'package:readmock/core/utils/colors.dart';
import 'package:readmock/domain/model/modelset.dart';
import 'package:readmock/presentation/pages/exam/pages/test_overview.dart';
import 'package:readmock/presentation/widgets/not_found.dart';

import '../../../widgets/custom_tab_bar.dart';
import 'modelset_list_screen.dart';

class BundleOverview extends StatefulWidget {
  BundleOverview({Key? key, required this.modelSetBundle}) : super(key: key);

  ModelSetBundle modelSetBundle;

  @override
  State<BundleOverview> createState() => _BundleOverviewState();
}

class _BundleOverviewState extends State<BundleOverview>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: NestedScrollView(
              headerSliverBuilder: ((context, innerBoxIsScrolled) => [
                    SliverAppBar(
                        floating: false,
                        pinned: true,
                        snap: false,
                        elevation: 2,
                        expandedHeight: 220,
                        forceElevated: innerBoxIsScrolled,
                        iconTheme: IconThemeData(color: Colors.black),
                        title: Text(widget.modelSetBundle.category!.title! +
                            ' ' +
                            '(${widget.modelSetBundle.title!})'),

                        // iconTheme: IconThemeData(color: Colors.black),
                        backgroundColor: Colors.grey.shade300,
                        flexibleSpace: FlexibleSpaceBar(
                          title: Text(widget.modelSetBundle.title!),
                          centerTitle: true,
                          collapseMode: CollapseMode.pin,
                          background: Container(
                            decoration:
                                BoxDecoration(color: Colors.grey.shade300),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 20,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade400,
                                      borderRadius: BorderRadius.circular(45)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: Container(
                                      height: 70,
                                      width: 70,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(45)),
                                      child: Center(
                                          child: CachedNetworkImage(
                                              imageUrl: widget.modelSetBundle
                                                  .category!.icon!,
                                              height: 50,
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Icon(Icons.error),
                                              placeholder: (context, url) =>
                                                  Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                    strokeWidth: 1,
                                                  )))),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(widget.modelSetBundle.title!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium!
                                            .copyWith(
                                              color: Colors.black,
                                            )),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                        widget.modelSetBundle.modelSets!.length
                                                .toString() +
                                            ' Sets',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(
                                              color: Colors.black,
                                            )),

                                    //More data about ModelSetBundle
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        bottom: CustomTabBar(
                          colorcode: Colors.white,
                          tabBar: tabController,
                          tabTitle1: 'Content',
                          tabTitle2: 'Overview',
                        ))
                  ]),
              body: TabBarView(controller: tabController, children: [
                ModelsetListScreen(
                  modelSetBundle: widget.modelSetBundle,
                ),
                widget.modelSetBundle.overview == null
                    ? NotFound(titile: 'No Overview Found')
                    : TestOverview(
                        overview: widget.modelSetBundle.overview,
                      )
              ]))

          //     CustomScrollView(
          //   slivers: [
          //     SliverAppBar(
          //       floating: false,
          //       pinned: true,
          //       snap: false,
          //       elevation: 2,
          //       expandedHeight: 200,
          //       // iconTheme: IconThemeData(color: Colors.black),
          //       backgroundColor: Colors.indigo,
          //       flexibleSpace: FlexibleSpaceBar(
          //         centerTitle: true,
          //         collapseMode: CollapseMode.pin,
          //         title: Text('Computer Operator'),
          //         background: Container(
          //           decoration: BoxDecoration(color: Colors.blueGrey),
          //           child: Row(
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               // SizedBox(
          //               //   width: 60,
          //               // ),
          //               Container(
          //                 height: 80,
          //                 width: 80,
          //                 decoration: BoxDecoration(
          //                     color: Colors.grey.shade300,
          //                     borderRadius: BorderRadius.circular(45)),
          //                 child: Padding(
          //                   padding: const EdgeInsets.all(8.0),
          //                   child: Container(
          //                     height: 70,
          //                     width: 70,
          //                     decoration: BoxDecoration(
          //                         color: Colors.white,
          //                         borderRadius: BorderRadius.circular(45)),
          //                     child: Center(
          //                         child: Image.asset(
          //                       'assets/icons/tu.png',
          //                       height: 50,
          //                     )),
          //                   ),
          //                 ),
          //               ),
          //               SizedBox(
          //                 width: 30,
          //               ),
          //               // Text('Computer Operator',
          //               //     style: GoogleFonts.openSans(
          //               //         color: Colors.white,
          //               //         fontSize: 24,
          //               //         fontWeight: FontWeight.w600)),
          //             ],
          //           ),
          //         ),
          //       ),
          //     ),
          //     SliverPersistentHeader(
          //       pinned: true,
          //       delegate: PersistentHeader(
          //         widget: Container(
          //           height: 60,
          //           decoration: BoxDecoration(color: Colors.white, boxShadow: [
          //             BoxShadow(
          //                 color: Colors.grey.withOpacity(0.5),
          //                 spreadRadius: 1,
          //                 blurRadius: 3,
          //                 offset: Offset(0, 2))
          //           ]),
          //           child: Padding(
          //               padding: const EdgeInsets.all(0),
          //               child: TabBar(
          //                   controller: controller.tapController,
          //                   indicator: const BoxDecoration(
          //                       border: Border(
          //                           bottom: BorderSide(
          //                               width: 2.0, color: Colors.indigo))),
          //                   labelColor: Colors.indigo,
          //                   unselectedLabelColor: Colors.grey,
          //                   tabs: const [
          //                     Padding(
          //                       padding: EdgeInsets.all(10.0),
          //                       child: Text(
          //                         'Content ',
          //                         style: TextStyle(
          //                             fontSize: 16, fontWeight: FontWeight.w500),
          //                       ),
          //                     ),
          //                     Padding(
          //                       padding: EdgeInsets.all(10.0),
          //                       child: Text(
          //                         'Overview',
          //                         style: TextStyle(
          //                             fontSize: 16, fontWeight: FontWeight.w500),
          //                       ),
          //                     )
          //                   ])),
          //         ),
          //       ),
          //     ),
          //     SliverList(
          //       delegate: SliverChildListDelegate([
          //         Column(
          //           children: [
          //             Container(
          //               height: MediaQuery.of(context).size.height,
          //               child: TabBarView(
          //                   controller: controller.tapController,
          //                   children: [TestContent(), TestOverviewView()]),
          //             )

          //             // Expanded(
          //             //   child: TabBarView(
          //             //       controller: controller.tapController,
          //             //       children: [TestContent(), TestOverviewView()]),
          //             // )
          //           ],
          //         )
          //       ]),
          //     ),
          //   ],
          // )

          ),
    );
  }
}
