import 'package:flutter/material.dart';

import '../../../../core/resources/assets_manager.dart';
import '../../../widgets/social_button.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SocialWidget(
          iconUrl: IconAssets.facebook,
          socialName: 'Facebook',
          txtColor: Colors.indigo,
        ),
        const SizedBox(
          width: 40,
        ),
        const SocialWidget(
          iconUrl: IconAssets.google,
          socialName: 'Google',
          txtColor: Colors.indigo,
        )
      ],
    );
  }
}
