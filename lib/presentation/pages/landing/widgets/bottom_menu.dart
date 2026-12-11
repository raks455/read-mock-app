import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:readmock/config/app_text_styles.dart';

class BottomMenu extends StatelessWidget {
  final int? bottomMenuIndex;
  final ValueChanged<int>? onChanged;
  BottomMenu({this.bottomMenuIndex, this.onChanged});

  BottomNavigationBarItem getItem(
    String image,
    String title,
    int index,
    ThemeData theme,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        image,
        height: 18.0,
        width: 18.0,
        color: bottomMenuIndex == index ? Colors.indigo : Colors.blueGrey,
      ),
      label: title,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    List<BottomNavigationBarItem> items = [
      getItem('assets/nav_icons/home.svg', 'Home', 0, theme),
      getItem('assets/nav_icons/exam.svg', 'Tests', 1, theme),
      getItem('assets/nav_icons/resources.svg', 'Notices', 2, theme),
      getItem('assets/nav_icons/account.svg', 'Account', 3, theme),
    ];
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300, spreadRadius: 0, blurRadius: 10),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0)),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: bottomMenuIndex!,
          onTap: (value) {
            switch (value) {
              case 0:
                onChanged!(0);
                break;

              case 1:
                onChanged!(1);
                break;
              case 2:
                onChanged!(2);
                break;
              case 3:
                onChanged!(3);
                break;
              case 4:
                onChanged!(4);
                break;
            }
          },
          items: items,
          // gap between icon and label

          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle:
              AppTextStyle.h5TitleTextStyle().copyWith(color: Colors.indigo),
          unselectedLabelStyle: AppTextStyle.h5TitleTextStyle().copyWith(
            color: Colors.grey,
          ),
          unselectedIconTheme: const IconThemeData(size: 20),
          selectedIconTheme: const IconThemeData(size: 24),
        ),
      ),
    );
  }
}
