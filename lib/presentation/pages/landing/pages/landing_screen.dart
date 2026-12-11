import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/app_text_styles.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/core/di/locator.dart';
import 'package:readmock/presentation/pages/category/bloc/category/category_cubit.dart';
import 'package:readmock/presentation/pages/exam/pages/exam.dart';
import 'package:readmock/presentation/pages/home/home_screen.dart';
import 'package:readmock/presentation/pages/landing/bloc/landing_cubit/landing_cubit.dart';
import 'package:readmock/presentation/pages/noticeboard/pages/noticeboard_screen.dart';
import 'package:readmock/presentation/pages/profile/pages/profile_screen.dart';

import '../widgets/bottom_menu.dart';
import '../widgets/drawer.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  int _bottomMenuIndex = 0;

  final PageController _pageController = PageController();

  void _onBottomMenuChanged(int index) {
    setState(() {
      _bottomMenuIndex = index;
    });
  }

  @override
  void initState() {
    // TODO: implement initState

    context.read<LandingCubit>().getCategories();
    // context.read<LandingCubit>().getNoticeList();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(context),
        drawer: MenuDrawer(),
        body: PageView.builder(
            physics: const NeverScrollableScrollPhysics(),
            controller: _pageController,
            itemCount: 4,
            itemBuilder: (context, index) {
              switch (index) {
                case 0:
                  return const HomeScreen();

                case 1:
                  return const ExamScreen();
                case 2:
                  return NoticeboardScreen();
                case 3:
                  return ProfileScreen();
                default:
                  return const HomeScreen();
              }
            }),
        bottomNavigationBar: BottomMenu(
            bottomMenuIndex: _bottomMenuIndex,
            onChanged: (index) {
              _onBottomMenuChanged(index);

              _pageController.jumpToPage(index);

              // like normal page navigation
            }));
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      // systemOverlayStyle: const SystemUiOverlayStyle(
      //   // Status bar color
      //   statusBarColor: Colors.indigo,
      //   // Status bar brightness (optional)
      //   statusBarIconBrightness: Brightness.light, // For Android (dark icons)
      //   statusBarBrightness: Brightness.light, // For iOS (dark icons)
      // ),
      backgroundColor: Colors.white,
      elevation: 1,
      iconTheme: const IconThemeData(color: Colors.black),
      actions: [
        const SizedBox(
          width: 60,
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.07),
                    spreadRadius: 2,
                    blurRadius: 1,
                    offset: const Offset(0, 1), // changes position of shadow
                  ),
                ]),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.category,
                    arguments: false);
              },
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                          context.watch<LandingCubit>().state.category == null
                              ? "Select Category"
                              : context
                                  .watch<LandingCubit>()
                                  .state
                                  .category![1],
                          style: AppTextStyle.h5TitleTextStyle()),
                      const SizedBox(
                        width: 6,
                      ),
                      const Icon(Icons.expand_more)
                    ],
                  )),
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
