import 'package:flutter/material.dart';

class SocialWidget extends StatelessWidget {
  const SocialWidget({
    super.key,
    required this.iconUrl,
    required this.socialName,
    this.txtColor = Colors.black,
  });

  final String iconUrl;
  final String socialName;
  final Color txtColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.grey.withOpacity(0.3),
            )),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                iconUrl,
                height: 24,
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                socialName,
                style: TextStyle(fontWeight: FontWeight.w700, color: txtColor),
              )
            ],
          ),
        ),
      ),
    );
  }
}
