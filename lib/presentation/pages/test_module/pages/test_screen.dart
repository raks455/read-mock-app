import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/domain/model/modelset.dart';
import 'package:readmock/domain/model/modelset_details.dart';
import 'package:readmock/presentation/pages/exam/bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';
import 'package:readmock/presentation/pages/test_module/pages/result_screen.dart';
import 'package:readmock/presentation/pages/test_module/pages/test_drawer.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';

import '../../../../constant/enum.dart';
import '../../../../core/resources/values_manager.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../bloc/cubit/mock_test_cubit_cubit.dart';

class TestScreen extends StatefulWidget {
  TestScreen({super.key, required this.modelSet});

  final ModelSet modelSet;

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<MockTestCubitCubit>().getModelTestDetails(widget.modelSet.id!);
    context.read<MockTestCubitCubit>().setContext(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: context.read<MockTestCubitCubit>().scaffoldKey,
        endDrawer: const TestDrawer(),
        appBar: AppBar(
          systemOverlayStyle: const SystemUiOverlayStyle(
            // Status bar color
            statusBarColor: Colors.blueGrey,
            // Status bar brightness (optional)
            statusBarIconBrightness:
                Brightness.light, // For Android (dark icons)
            statusBarBrightness: Brightness.light, // For iOS (dark icons)
          ),
          backgroundColor: Colors.blueGrey,
          elevation: 0,
          leading: const SizedBox.shrink(),
          actions: [
            AppSizeBox.height10,
            BlocBuilder<MockTestCubitCubit, MockTestCubitState>(
              builder: (context, state) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: 1 -
                          state.duration!.inSeconds /
                              Duration(hours: 1).inSeconds,
                      strokeWidth: 4,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.pause,
                        color: Colors.white,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocConsumer<MockTestCubitCubit, MockTestCubitState>(
                  listener: (context, state) {
                    if (state.submitTestStatus == StateStatusEnum.success) {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => ResultScreen()));
                    }
                    if (state.submitTestStatus == StateStatusEnum.error) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(state.submitTestError ?? 'Error')));
                    }
                    if (state.submitTestStatus == StateStatusEnum.loading) {
                      DialogUtils.buildLoadingDialog(context,
                          title: 'Submitting..');
                    }
                  },
                  builder: (context, state) {
                    return state.duration != null
                        ? Text(
                            '${state.duration!.inHours.toString().padLeft(2, '0')}:${(state.duration!.inMinutes % 60).toString().padLeft(2, '0')}:${(state.duration!.inSeconds % 60).toString().padLeft(2, '0')}',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(color: Colors.white),
                          )
                        : const SizedBox.shrink();
                  },
                ),
                const SizedBox(
                  height: 4,
                ),
                Text(
                  widget.modelSet.title!,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .copyWith(color: Colors.white),
                ),
              ],
            ),
            const Spacer(),
            Center(
              child: InkWell(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (allertContext) {
                        return AlertDialog(
                          title: Text('Submit Test'),
                          content:
                              Text('Are you sure you want to submit the test?'),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Cancel')),
                            TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  context
                                      .read<MockTestCubitCubit>()
                                      .submitTest(context);
                                },
                                child: Text('Submit')),
                          ],
                        );
                      });
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('SUBMIT',
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            )
          ],
        ),
        body: BlocBuilder<MockTestCubitCubit, MockTestCubitState>(
            builder: (context, state) {
          if (state.modelsetDetailsStatus == StateStatusEnum.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.modelsetDetailsStatus == StateStatusEnum.success) {
            return Column(
              children: [
                state.modelsetDetails!.sections!.isNotEmpty
                    ? Container(
                        decoration:
                            BoxDecoration(color: Colors.white, boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 7,
                            offset: const Offset(
                                0, 0), // changes position of shadow
                          ),
                        ]),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 4),
                          child: Row(
                            children: [
                              //dropdown button for select gk , iq and reasoning
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey.withOpacity(0.5)),
                                    borderRadius: BorderRadius.circular(4)),
                                child: DropdownButton<Section>(
                                  value: state.modelsetDetails!.sections![0],
                                  items: state.modelsetDetails!.sections!
                                      .map((e) => DropdownMenuItem(
                                            value: e,
                                            child: Text(e.title!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium!),
                                          ))
                                      .toList(),
                                  onChanged: (value) {},
                                ),
                              ),

                              // save icon button
                              const Spacer(),

                              //image button tranlate icon
                              InkWell(
                                onTap: () {
                                  Scaffold.of(context).openEndDrawer();
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.blueGrey,
                                  ),
                                  child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Image.asset(
                                        'assets/icons/dots.png',
                                        height: 24,
                                        width: 24,
                                      )),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
                Expanded(
                  child: PageView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (index) {
                      // controller.currentQuestion(index);
                      // controller.setIsVisited(index);
                    },
                    controller:
                        context.read<MockTestCubitCubit>().pageViewController,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        child: SingleChildScrollView(
                          child: Column(children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 7,
                                    offset: const Offset(
                                        0, 0), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    builQuestionNo(index),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    HtmlWidget(
                                      state.modelsetDetails!.questions![index]
                                          .question!,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            buildOption(
                                state.modelsetDetails!.questions![index]
                                    .options!,
                                index),
                            const SizedBox(
                              height: 20,
                            )
                          ]),
                        ),
                      );
                    },
                    itemCount: state.modelsetDetails!.questions!.length,
                  ),
                ),
              ],
            );
          }

          if (state.modelsetDetailsStatus == StateStatusEnum.error) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return const SizedBox.shrink();
        }),
        bottomNavigationBar: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    //if possible then previous question
                    context.read<MockTestCubitCubit>().previousQuestion();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Icon(
                        Icons.arrow_back,
                        size: 24,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                !context.watch<MockTestCubitCubit>().isLastQuestion
                    ? InkWell(
                        onTap: () {
                          context.read<MockTestCubitCubit>().nextQuestion();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 30, vertical: 10),
                            child: Text('Next >'),
                          ),
                        ),
                      )
                    : SizedBox()
              ],
            ),
          ),
        ));
  }

  Widget builQuestionNo(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // question number and +1.0 for each right ans and -0.33 for each wrong ans

            Text('Q.', style: Theme.of(context).textTheme.titleLarge!),
            const SizedBox(
              width: 4,
            ),
            Text(
              '${index + 1}',
              style: Theme.of(context).textTheme.titleLarge!,
            ),
            const Spacer(),

            const SizedBox(
              width: 10,
            ),
            Container(
                decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                      text: TextSpan(children: [
                    TextSpan(
                        text: '+1.0',
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall!
                            .copyWith(fontSize: 16)),
                    TextSpan(
                        text: ' / ',
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall!
                            .copyWith(fontSize: 16)),
                    TextSpan(
                        text: '-0.33',
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall!
                            .copyWith(fontSize: 16, color: Colors.red)),
                  ])),
                )),
            const SizedBox(
              width: 10,
            ),
            Container(
              decoration: const BoxDecoration(
                  color: Colors.red, shape: BoxShape.circle),
              child: const Padding(
                padding: EdgeInsets.all(4.0),
                child: Icon(
                  Icons.bookmark_outline,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            InkWell(
              onTap: () {
                context.read<MockTestCubitCubit>().setIsMarked();
                // controller.setIsMarked(controller.currentQuestion.value);
              },
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.blue, shape: BoxShape.circle),
                child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.verified,
                      color: Colors.white,
                    )),
              ),
            ),
          ],
        ),

        // mark for review container

        const SizedBox(
          height: 10,
        ),
        Visibility(
          visible: context
                  .read<MockTestCubitCubit>()
                  .state
                  .modelsetDetails!
                  .questions![index]
                  .isMarked ??
              false,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.7),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10))),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Marked for review',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(color: Colors.white70),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget buildOption(List<Option> listOption, int questionIndex) {
    return Column(
      children: [
        // // option
        // // container with A, B, C, D boxshadow and padding
        ...List.generate(listOption.length, (index) {
          //list of option
          final option = [
            'A',
            'B',
            'C',
            'D',
          ];
          // list of option text
          final optionText = [
            'एक दिन',
            'दुई दिन',
            'तीन दिन',
            'चार दिन',
          ];

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: InkWell(
              onTap: () {
                context
                    .read<MockTestCubitCubit>()
                    .selectOption(listOption[index]);
              },
              child: Container(
                decoration: BoxDecoration(
                    color: context
                                .read<MockTestCubitCubit>()
                                .state
                                .modelsetDetails!
                                .questions![questionIndex]
                                .selectedOption ==
                            listOption[index]
                        ? Colors.blueAccent
                        : Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          blurRadius: 5,
                          spreadRadius: 2,
                          offset: const Offset(0, 2))
                    ]),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        //circl with border
                        decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey)),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: context
                                      .read<MockTestCubitCubit>()
                                      .state
                                      .modelsetDetails!
                                      .questions![questionIndex]
                                      .selectedOption ==
                                  listOption[index]
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.green,
                                  size: 14,
                                )
                              : Text(option[index],
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge!
                                      .copyWith(
                                        fontSize: 16,
                                      )),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Text(listOption[index].option!,
                            style: context
                                        .read<MockTestCubitCubit>()
                                        .state
                                        .modelsetDetails!
                                        .questions![questionIndex]
                                        .selectedOption ==
                                    listOption[index]
                                ? Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .copyWith(fontSize: 16, color: Colors.white)
                                : Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .copyWith(fontSize: 16)),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
