import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:readmock/core/resources/styles_manager.dart';
import 'package:readmock/presentation/pages/exam/pages/exam_list.dart';
import 'package:readmock/presentation/pages/exam/pages/test_overview_view.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';

import '../../../../constant/enum.dart';
import '../../../widgets/custom_tab_bar.dart';
import '../../../widgets/free_tag.dart';
import '../../../widgets/not_found.dart';
import '../../../widgets/shrimmer_list.dart';
import '../bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';
import 'test_activity_list.dart';

class ExamScreen extends StatefulWidget {
  const ExamScreen({Key? key}) : super(key: key);

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> with TickerProviderStateMixin {
  late TabController testTabController;

  @override
  void initState() {
    testTabController = TabController(length: 2, vsync: this);
    // TODO: implement initState
    super.initState();
    context.read<ModelsetBundleCubitCubit>().getModelSetBundle();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        contentPadding: EdgeInsets.zero,
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<ModelsetBundleCubitCubit>().getModelSetBundle();
          },
          child:
              BlocBuilder<ModelsetBundleCubitCubit, ModelsetBundleCubitState>(
            builder: (context, state) {
              if (state.status == StateStatusEnum.loading) {
                return const Shrimmer();
              } else if (state.status == StateStatusEnum.success) {
                return state.modelSetBundleList!.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: NotFound(
                          titile: 'No Model Set Bundle Found',
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        itemCount: state.modelSetBundleList!.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => BundleOverview(
                                            modelSetBundle: state
                                                .modelSetBundleList![index],
                                          )));
                            },
                            child: Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 16, horizontal: 10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.shade300,
                                          blurRadius: 5,
                                          spreadRadius: 1)
                                    ]),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.select_all,
                                      color: Colors.indigo,
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Text(
                                      state.modelSetBundleList![index].title!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const Spacer(),
                                    const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 18,
                                      color: Colors.grey,
                                    )
                                  ],
                                )),
                          );
                        });
              } else {
                return const Center(
                  child: Text('Something went wrong'),
                );
              }
            },
          ),
        ));
  }
}
