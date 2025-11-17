import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter_gap/flutter_gap.dart';

class BuildOTPBody extends StatelessWidget {
  const BuildOTPBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('OTP Verification', style: TextStyles.textStyle30),
          Gap(10),
          Text(
            'Enter the verification code we just sent on your email address.',
            style: TextStyles.textStyle16.copyWith(color: AppColors.grayColor),
          ),
          Gap(32),
          Pinput(
            length: 6,
            keyboardType: TextInputType.number,
            focusedPinTheme: PinTheme(
              textStyle: TextStyles.textStyle22.copyWith(
                color: AppColors.darkColor,
              ),
              width: 70,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.fillColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.primaryColor, width: 1.2),
              ),
            ),
            defaultPinTheme: PinTheme(
              textStyle: TextStyles.textStyle22.copyWith(
                color: AppColors.darkColor,
              ),
              width: 70,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.fillColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.borderColor, width: 1),
              ),
            ),
          ),
          Gap(38),
          DefaultBottom(text: 'Verify', onPressed: () {}),
        ],
      ),
    );
  }
}
