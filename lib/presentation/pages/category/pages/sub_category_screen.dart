import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/domain/model/category.dart';

import '../../../common_bloc/auth/auth_bloc.dart';
import '../../landing/bloc/landing_cubit/landing_cubit.dart';

class SubCategoryScreen extends StatefulWidget {
  SubCategoryScreen(
      {super.key, required this.subCategories, required this.isFirst});

  List<ExamCategory> subCategories = [];
  bool isFirst;

  @override
  State<SubCategoryScreen> createState() => _SubCategoryScreenState();
}

class _SubCategoryScreenState extends State<SubCategoryScreen> {
  ExamCategory? selectedCategory;

  void setCateogry() {
    BlocProvider.of<LandingCubit>(context)
        .selectCategory(widget.subCategories[0]);
  }

  @override
  void initState() {
    // TODO: implement initState
    setCateogry();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(
                  Icons.cancel,
                  color: Colors.black,
                  size: 30,
                )),
            const SizedBox(
              width: 20,
            )
          ],
        ),
        body: Column(
          children: [
            categoryTitle(),
            Expanded(
                child: ListView.builder(
                    itemCount: widget.subCategories.length,
                    itemBuilder: (context, index) {
                      //icon and trailing icon

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            border: Border.all(
                              color: context
                                          .watch<LandingCubit>()
                                          .state
                                          .examCategory!
                                          .id ==
                                      widget.subCategories[index].id
                                  ? Colors.indigo.shade200
                                  : Colors.white,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                spreadRadius: 1,
                              )
                            ],
                          ),
                          child: ListTile(
                            onTap: () {
                              log('selected category ${widget.subCategories[index]}');
                              BlocProvider.of<LandingCubit>(context)
                                  .selectCategory(widget.subCategories[index]);
                            },
                            title: Text(
                              widget.subCategories[index].title!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // subtitle: Text(
                            //   state.categories![index].!,
                            //   style: const TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.w500,

                            trailing: Icon(
                              context
                                          .watch<LandingCubit>()
                                          .state
                                          .examCategory!
                                          .id ==
                                      widget.subCategories[index].id
                                  ? Icons.check_circle_sharp
                                  : Icons.arrow_forward_ios_sharp,
                              color: context
                                          .watch<LandingCubit>()
                                          .state
                                          .examCategory!
                                          .id ==
                                      widget.subCategories[index].id
                                  ? Colors.green
                                  : Colors.grey.shade300,
                              size: 24,
                            ),
                          ),
                        ),
                      );
                    }))
          ],
        ),
        bottomNavigationBar:
            BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {
          if (state is AuthState) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<LandingCubit>().setCateogry(context);
                  },
                  child: const Text('Continue'),
                ),
              ),
            );
          }
          return const SizedBox();
        }));
  }

  Widget categoryTitle() {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Exam Category',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            'You can switch between exams later as well',
            style: TextStyle(color: Colors.black.withOpacity(0.8)),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
