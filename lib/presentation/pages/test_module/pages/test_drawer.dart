import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:readmock/presentation/pages/test_module/bloc/cubit/mock_test_cubit_cubit.dart';
import 'package:readmock/presentation/pages/test_module/pages/question_indicator.dart';

import '../../../../core/resources/values_manager.dart';
import 'circle_container.dart';

class TestDrawer extends StatelessWidget {
  const TestDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    var mockTestCubutState = context.watch<MockTestCubitCubit>();
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      child: SafeArea(
        child: Column(children: [
          AppSizeBox.height10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                const Text(
                  'Computer Operator',
                ),
                const Spacer(),
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close)),
              ],
            ),
          ),

          // const HorizontalLine(),
          AppSizeBox.height10,
          // Gridview and listview button here

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      mockTestCubutState.changeDrawerView(true);
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: mockTestCubutState.state.isGridDrawer == true
                            ? Colors.blueGrey
                            : Colors.white,
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.grid_view,
                            color:
                                mockTestCubutState.state.isGridDrawer == false
                                    ? Colors.blueGrey
                                    : Colors.white,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Grid View',
                            style: TextStyle(
                                color: mockTestCubutState.state.isGridDrawer ==
                                        false
                                    ? Colors.blueGrey
                                    : Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      mockTestCubutState.changeDrawerView(false);
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: mockTestCubutState.state.isGridDrawer == false
                            ? Colors.blueGrey
                            : Colors.white,
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.list,
                            color: mockTestCubutState.state.isGridDrawer == true
                                ? Colors.blueGrey
                                : Colors.white,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'List View',
                            style: TextStyle(
                                color: mockTestCubutState.state.isGridDrawer ==
                                        true
                                    ? Colors.blueGrey
                                    : Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const CircleContainer(color: Colors.green),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context
                          .read<MockTestCubitCubit>()
                          .totalAnsweredQuestion
                          .toString(),
                    ),
                  ],
                ),
                Row(
                  children: [
                    CircleContainer(color: Colors.orange[100]!),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context
                          .read<MockTestCubitCubit>()
                          .totalUnAnsweredQuestion
                          .toString(),
                    ),
                  ],
                ),
                Row(
                  children: [
                    CircleContainer(color: Colors.blue[400]!),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context
                          .read<MockTestCubitCubit>()
                          .totalMarkedQuestion
                          .toString(),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const CircleContainer(color: Colors.white),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      context
                          .read<MockTestCubitCubit>()
                          .totalNotVisitedQuestion
                          .toString(),
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          mockTestCubutState.state.isGridDrawer == true
              ? Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            mainAxisExtent:
                                MediaQuery.of(context).size.width / 7),
                        itemBuilder: (gridcontext, index) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<MockTestCubitCubit>()
                                  .scaffoldKey
                                  .currentState!
                                  .closeEndDrawer();
                              context
                                  .read<MockTestCubitCubit>()
                                  .selectedQuestion(index);
                            },
                            child: Stack(
                              children: [
                                Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        color: mockTestCubutState
                                                    .state.currentIndex ==
                                                index
                                            ? Colors.white
                                            : mockTestCubutState
                                                .questionIndicatorColorn(index),
                                        shape: mockTestCubutState
                                                    .state.currentIndex ==
                                                index
                                            ? BoxShape.rectangle
                                            : BoxShape.circle),
                                    child: Center(child: Text('${index + 1}'))),
                                Positioned(
                                  top: 0,
                                  right: -2,
                                  child: mockTestCubutState
                                          .state
                                          .modelsetDetails!
                                          .questions![index]
                                          .isMarked!
                                      ? Container(
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle),
                                          child: Icon(Icons.verified,
                                              color: Colors.blue[400]!),
                                        )
                                      : Container(),
                                )
                              ],
                            ),
                          );
                        },
                        itemCount: mockTestCubutState.totalQuestion,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                      ),
                    ),
                  ),
                )
              :

              // list view

              Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ListView.builder(
                        itemBuilder: (listcontext, index) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<MockTestCubitCubit>()
                                  .scaffoldKey
                                  .currentState!
                                  .closeEndDrawer();
                              context
                                  .read<MockTestCubitCubit>()
                                  .selectedQuestion(index);
                            },
                            child: Container(
                                padding: const EdgeInsets.all(8),
                                margin: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 5),
                                decoration: BoxDecoration(
                                  color:
                                      mockTestCubutState.state.currentIndex ==
                                              index
                                          ? Colors.white
                                          : mockTestCubutState
                                              .questionIndicatorColorn(index),
                                  border:
                                      mockTestCubutState.state.currentIndex ==
                                              index
                                          ? Border.all(color: Colors.grey)
                                          : null,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${index + 1}.',
                                      textAlign: TextAlign.center,
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: HtmlWidget(
                                          mockTestCubutState
                                              .state
                                              .modelsetDetails!
                                              .questions![index]
                                              .question!,
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                          );
                        },
                        itemCount: mockTestCubutState.totalQuestion,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                      ),
                    ),
                  ),
                ),

          // list view

          Spacer(),
          const QuestionIndicator()
          // container that show the indicator with title
        ]),
      ),
    );
  }
}
