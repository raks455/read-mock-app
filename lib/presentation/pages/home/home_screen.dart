import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/app_decoration.dart';
import 'package:readmock/config/app_styles.dart';
import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/constant/enum.dart';
import 'package:readmock/presentation/pages/home/home_bloc/home_cubit.dart';
import 'package:readmock/presentation/pages/home/widgets/notice_section.dart';
import 'package:readmock/presentation/pages/noticeboard/pages/noticeboard_screen.dart';
import 'package:readmock/presentation/widgets/custom_appbar.dart';
import 'package:readmock/presentation/widgets/custom_scaffold.dart';
import 'package:shimmer/shimmer.dart';

import '../../../config/app_theme.dart';
import '../../../config/routes_manager.dart';
import '../../../core/resources/styles_manager.dart';

import '../../widgets/custom_logo_card.dart';
import '../../widgets/loading_carousel.dart';
import '../category/bloc/category/category_cubit.dart';
import '../landing/bloc/landing_cubit/landing_cubit.dart';
import '../profile/profile_bloc/profile_cubit.dart';
import 'widgets/carousel_section.dart';
import 'widgets/quick_link.dart';

import '../../../core/resources/values_manager.dart';

import '../../widgets/free_tag.dart';
import '../../widgets/horizontal_line.dart';
import 'widgets/quick_link_button_type1.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        contentPadding: const EdgeInsets.all(0),
        body: SingleChildScrollView(
          child: Column(
            children: [
              AppSizeBox.height10,

              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state.profileStatus == StateStatusEnum.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  //Hi user

                  if (state.profileStatus == StateStatusEnum.success) {
                    return SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: Text(
                                  // 'Hi ${state.profileModel!.fullName ?? ''} ',
                                  // remove the surename
                                  'Hi ${state.profileModel!.fullName.split(' ')[0]} ',
                                  style: AppStyle.txtInterBold14
                                      .copyWith(color: Colors.black)),
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Text('Let\'s learn something new today ! ',
                                style: AppTextStyle.h3TitleTextStyle()
                                    .copyWith(color: Colors.grey)),
                          ],
                        ),
                      ),
                    );
                  }
                  return Container();
                },
              ),

              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  // log('state.categoryDetails ${state.categoryDetails?.title ?? 'null'}');
                  if (state.categoryDetails != null &&
                      state.categoryDetails!.title != null) {
                    return CustomCarousel(
                        images: state.categoryDetails!.banners!
                            .map((e) => e.image!)
                            .toList());
                  } else {
                    return LoadingCarousel();
                  }
                },
              ),
              AppSizeBox.height10,
              const HorizontalLine(),

              //using profile cubit

              Stack(
                children: [
                  Container(
                    color: Colors.indigo.shade50,
                    height: 100,
                    width: double.infinity,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: Row(
                          children: [
                            Text('Important Notice',
                                style: AppStyle.txtInterBold14
                                    .copyWith(color: Colors.black)),

                            //see all button
                            const Spacer(),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => NoticeboardScreen(
                                              isAppbar: true,
                                            )));
                              },
                              child: Text('See All',
                                  style: AppStyle.txtInterBold14
                                      .copyWith(color: Colors.black)),
                            )
                          ],
                        ),
                      ),
                      AppSizeBox.height10,
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          if (state.noticeList != null &&
                              state.noticeList!.isNotEmpty) {
                            return NoticeSection(notices: state.noticeList!);
                          } else {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: SizedBox(
                                height: 100,
                                child: Container(
                                  decoration: AppDecoration.outlineBlack9001e
                                      .copyWith(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                  child: Shimmer.fromColors(
                                    baseColor: Colors.grey.shade300,
                                    highlightColor: Colors.grey.shade100,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          //notice image

                                          Container(
                                            height: 60,
                                            width: 60,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                          ),

                                          const SizedBox(
                                            width: 16,
                                          ),

                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                //notice title
                                                Container(
                                                  height: 12,
                                                  width: double.infinity,
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),

                                                //notice description
                                                Container(
                                                  height: 10,
                                                  width: double.infinity,
                                                  margin: const EdgeInsets.only(
                                                      right: 40),
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),

                                                Container(
                                                  height: 10,
                                                  width: double.infinity,
                                                  margin: const EdgeInsets.only(
                                                      right: 100),
                                                  color: Colors.white,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  )
                ],
              ),

              const SizedBox(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Container(
                  decoration: AppDecoration.outlineBlack9001e
                      .copyWith(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 5,
                        ),
                        Text('Quick Link',
                            style: AppStyle.txtInterBold14
                                .copyWith(color: Colors.black)),
                        const SizedBox(
                          height: 16,
                        ),
                        Container(
                          child: Row(
                            children: [
                              QuickLinkButtonType1(
                                  icon: 'assets/icons/online_test.png',
                                  title: 'Notes & Videos',
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRouter.courseContent,
                                    );
                                  }),
                              const SizedBox(
                                width: 8,
                              ),
                              QuickLinkButtonType1(
                                  icon: 'assets/icons/quiz.png',
                                  title: 'Mock Test',
                                  onPressed: () {}),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              // DailyQuize(),

              // Explore more category in list view

              //Text Explore more category

              const SizedBox(
                height: 10,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text('Explore more category',
                        style: AppStyle.txtInterBold14
                            .copyWith(color: Colors.black)),
                    const Spacer(),
                  ],
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                if (state is CategoryLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is CategoryLoaded) {
                  return BlocBuilder<LandingCubit, LandingState>(
                      builder: (context, landingState) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: state.categories!.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                                onTap: () {
                                  context
                                      .read<LandingCubit>()
                                      .selectCategory(state.categories![index]);
                                  Navigator.pushNamed(
                                      context, AppRouter.category,
                                      arguments: false);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 8),
                                  child: Container(
                                    height: 80,
                                    width: double.infinity,
                                    decoration: AppDecoration.outlineBlack9001e
                                        .copyWith(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                    child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          // CustomLogoCard(
                                          //   imageUrl:
                                          //       state.categories![index].icon!,
                                          // ),

                                          Image.network(
                                            state.categories![index].icon!,
                                            height: 60,
                                            width: 60,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),

                                          Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                    state.categories![index]
                                                        .title!,
                                                    style: AppStyle
                                                        .txtInterBold14
                                                        .copyWith(
                                                            color:
                                                                Colors.black)),
                                                const SizedBox(
                                                  height: 5,
                                                ),
                                                Text(
                                                  state.categories![index].title
                                                      .toString(),
                                                  textAlign: TextAlign.center,
                                                  style: AppStyle
                                                      .txtInterRegular12
                                                      .copyWith(
                                                          color: Colors.grey),
                                                )
                                              ],
                                            ),
                                          ),
                                          const Spacer()
                                        ]),
                                  ),
                                ));
                          }),
                    );
                  });
                }

                return const Placeholder();
              }),

              // contianer with learn More container with app name and slogan

              Container(
                height: 140,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: primaryColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SizedBox(
                        height: 20,
                      ),
                      Text('GyanKala',
                          style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                          'Better education equals a better nation. Be educated and feel empowered.\n@GyanKala 2021 All Rights Reserved',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white)),
                      SizedBox(
                        height: 10,
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

class DailyQuize extends StatelessWidget {
  const DailyQuize({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: AppDecoration.outlineBlack9001e
            .copyWith(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Play Daily Quiz',
                    style:
                        AppStyle.txtInterBold14.copyWith(color: Colors.black),
                  ),

                  //timer  for daily quiz with box style
                  const Spacer(),
                  Row(
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: BorderRadius.circular(5)),
                        child: Center(
                          child: Text(
                            '12',
                            style: getMediumStyle(),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 6,
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: BorderRadius.circular(5)),
                        child: Center(
                          child: Text(
                            '12',
                            style: getMediumStyle(),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 6,
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: BorderRadius.circular(5)),
                        child: Center(
                          child: Text(
                            '12',
                            style: getMediumStyle(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 20),
                      child: Text(
                          'Which of the following is an example of a non-volatile memory ?',
                          style: getRegularStyle(
                              fontSize: 14, color: Colors.black)),
                    ),
                    Container(
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Text('Language : English/Nepali',
                                style: getLightStyle()),
                            const Spacer(),
                            const Icon(
                              Icons.play_circle,
                              color: Colors.indigo,
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
