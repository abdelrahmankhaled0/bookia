import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../../core/widgets/default_bottom.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.welcomeImage,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(flex: 3),
                  SvgPicture.asset(AppImages.logoSvg),
                  Gap(28),
                  Text('Order Your Book Now!', style: TextStyles.textStyle20),
                  Spacer(flex: 6),
                  DefaultBottom(
                    onPressed: () {
                      pushTo(context, AppRoutes.login);
                    },
                    text: 'Login',
                  ),
                  Gap(15),
                  DefaultBottom(
                    onPressed: () {
                      pushTo(context, AppRoutes.register);
                    },
                    text: 'Register',
                    bgColor: AppColors.backgroundColor,
                    fgColor: AppColors.darkColor,
                    borderColor: AppColors.darkColor,
                  ),
                  Spacer(flex: 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
