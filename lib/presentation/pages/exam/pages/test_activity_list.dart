import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/presentation/widgets/modelset_card.dart';
import 'package:readmock/presentation/widgets/not_found.dart';

import '../../../../constant/enum.dart';
import '../../../widgets/shrimmer_list.dart';
import '../bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';

class TestActivityList extends StatefulWidget {
  const TestActivityList({super.key});

  @override
  State<TestActivityList> createState() => _TestActivityListState();
}

class _TestActivityListState extends State<TestActivityList> {
  @override
  void initState() {
    super.initState();
    context.read<ModelsetBundleCubitCubit>().getTestActivity();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: BlocBuilder<ModelsetBundleCubitCubit, ModelsetBundleCubitState>(
        builder: (context, state) {
          if (state.testActivityStatus == StateStatusEnum.loading) {
            return const Center(
              child: Shrimmer(),
            );
          } else if (state.testActivityStatus == StateStatusEnum.error) {
            return Center(
              child: Text(state.testActivityErrorMessage!),
            );
          } else if (state.testActivityStatus == StateStatusEnum.success) {
            return state.testActivityList!.isEmpty
                ? const Center(
                    child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: NotFound(titile: 'No Activity Found'),
                  ))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.testActivityList!.length,
                    itemBuilder: (context, index) {
                      return ModelSetCard(
                        index: index,
                        modelSet: state.testActivityList![index],
                        isActivity: true,
                      );
                    },
                  );
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
