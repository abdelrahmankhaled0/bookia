import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gap/flutter_gap.dart';

class DefaultSocialLoginBottom extends StatelessWidget {
  const DefaultSocialLoginBottom({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  final String text;
  final SvgPicture icon;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0.0,
          overlayColor: AppColors.primaryColor,
          backgroundColor: AppColors.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
            side: BorderSide(width: 1, color: AppColors.borderColor),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            Gap(9),
            Text(
              text,
              style: TextStyles.textStyle14.copyWith(
                color: AppColors.darkGrayColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
