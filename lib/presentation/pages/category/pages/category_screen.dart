import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/app_theme.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/core/resources/styles_manager.dart';
import 'package:readmock/presentation/common_bloc/auth/auth_bloc.dart';
import 'package:readmock/presentation/pages/category/bloc/category/category_cubit.dart';
import 'package:readmock/presentation/pages/category/pages/sub_category_screen.dart';
import 'package:readmock/presentation/pages/landing/bloc/landing_cubit/landing_cubit.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';

import '../../../widgets/custom_logo_card.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key, this.isFirst = false});

  bool isFirst;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          !isFirst
              ? IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(
                    Icons.cancel,
                    color: Colors.black,
                    size: 30,
                  ))
              : const SizedBox(),
          const SizedBox(
            width: 20,
          )
        ],
      ),
      body: Column(
        children: [
          categoryTitle(),
          BlocBuilder<CategoryCubit, CategoryState>(builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CategoryLoaded) {
              return BlocBuilder<LandingCubit, LandingState>(
                  builder: (context, landingState) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                        itemCount: state.categories!.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                          mainAxisExtent:
                              MediaQuery.of(context).size.width / 1.8,
                        ),
                        itemBuilder: (context, index) {
                          return InkWell(
                              onTap: () {
                                if (state
                                    .categories![index].children!.isNotEmpty) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              SubCategoryScreen(
                                                  isFirst: isFirst,
                                                  subCategories: state
                                                      .categories![index]
                                                      .children!)));
                                } else {
                                  log("category: ${state.categories![index]}");

                                  // context
                                  //     .read<LandingCubit>()
                                  //     .selectCategory(state.categories![index]);
                                  BlocProvider.of<LandingCubit>(context)
                                      .selectCategory(state.categories![index]);

                                  log('fi');
                                }
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 80,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.grey.shade50,
                                    border: Border.all(
                                        width: 1,
                                        color: landingState.examCategory != null
                                            ? landingState.examCategory!.id! !=
                                                    state.categories![index].id
                                                ? Colors.grey.shade300
                                                : appTheme.primaryColor
                                            : Colors.grey.shade300),
                                  ),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomLogoCard(
                                          imageUrl:
                                              state.categories![index].icon!,
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                  state.categories![index]
                                                      .title!,
                                                  style: getMediumStyle()),
                                              // Text(
                                              //     controller
                                              //         .courseCategoryList[index]
                                              //         .description
                                              //         .toString(),
                                              //     textAlign: TextAlign.center,
                                              //     style:
                                              //         MyTextStyle.description(
                                              //             fontSize: 13)),
                                            ],
                                          ),
                                        ),
                                        context
                                                    .watch<LandingCubit>()
                                                    .state
                                                    .examCategory !=
                                                null
                                            ? context
                                                        .watch<LandingCubit>()
                                                        .state
                                                        .examCategory!
                                                        .id !=
                                                    state.categories![index].id
                                                ? const SizedBox()
                                                : const Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 10),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(
                                                        Icons
                                                            .check_circle_sharp,
                                                        color: Colors.green,
                                                      ),
                                                    ),
                                                  )
                                            : const SizedBox(),
                                      ]),
                                ),
                              ));
                        }),
                  ),
                );
              });
            }

            return const Placeholder();
          }),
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

                  /// if not selected then Show use different color

                  onPressed: () async {
                    if (context.read<LandingCubit>().state.examCategory !=
                        null) {
                      await context.read<LandingCubit>().setCateogry(context);
                    }
                  },
                  child: const Text('Continue'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        context.watch<LandingCubit>().state.examCategory != null
                            ? appTheme.primaryColor
                            : Colors.grey.shade500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )),
            ),
          );
        }
        return const SizedBox();
      }),
    );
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
