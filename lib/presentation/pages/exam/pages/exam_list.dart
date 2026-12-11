import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/core/resources/styles_manager.dart';
import 'package:readmock/presentation/pages/exam/pages/test_overview_view.dart';
import 'package:readmock/presentation/widgets/not_found.dart';
import 'package:readmock/presentation/widgets/shrimmer_list.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../constant/enum.dart';
import '../bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';
import 'modelset_list_screen.dart';

class ExamList extends StatefulWidget {
  const ExamList({super.key});

  @override
  State<ExamList> createState() => _ExamListState();
}

class _ExamListState extends State<ExamList> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<ModelsetBundleCubitCubit>().getModelSetBundle();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ModelsetBundleCubitCubit, ModelsetBundleCubitState>(
      builder: (context, state) {
        if (state.status == StateStatusEnum.loading) {
          return Shrimmer();
        } else if (state.status == StateStatusEnum.success) {
          return state.modelSetBundleList!.isEmpty
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: NotFound(
                    titile: 'No Model Set Bundle Found',
                  ),
                )
              : ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shrinkWrap: true,
                  itemCount: state.modelSetBundleList!.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => BundleOverview(
                                      modelSetBundle:
                                          state.modelSetBundleList![index],
                                    )));
                      },
                      child: Container(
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
                                style: Theme.of(context).textTheme.titleMedium,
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
    );
  }
}
