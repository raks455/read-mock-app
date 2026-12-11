import 'package:flutter/material.dart';

import '../../core/resources/assets_manager.dart';

class NotFound extends StatelessWidget {
  const NotFound({super.key, required this.titile});
  final String titile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Image.asset(ImageAssets.no_found)),
        const SizedBox(
          height: 20,
        ),
        Text(
          titile,
          style: Theme.of(context).textTheme.labelLarge,
        ),

        //subtitle
        const SizedBox(
          height: 10,
        ),
        Text(
          "Sorry, we couldn't find any results.",
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
