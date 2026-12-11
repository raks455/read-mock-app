import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:readmock/core/resources/styles_manager.dart';

class QuickLinkButton extends StatelessWidget {
  QuickLinkButton(
      {super.key,
      required this.icon,
      required this.title,
      required this.onPressed});

  final String icon;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onPressed();
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              icon,
              height: 34,
            ),
          ),
          Text(
            title,
            style: getLightStyle(),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
