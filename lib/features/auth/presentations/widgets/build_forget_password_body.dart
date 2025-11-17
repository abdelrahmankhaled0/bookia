import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:bookia/core/widgets/default_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class BuildForgetPasswordBody extends StatelessWidget {
  const BuildForgetPasswordBody({
    super.key,
    required this.formKey,
    required this.emailController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22.0),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Forgot Password?',
              style: TextStyles.textStyle30.copyWith(
                color: AppColors.darkColor,
              ),
            ),
            Gap(10),
            Text(
              'Don\'t worry! It occurs. Please enter the email address linked with your account.',
              style: TextStyles.textStyle16.copyWith(
                color: AppColors.grayColor,
              ),
            ),
            Gap(30),
            DefaultFormFiled(
              controller: emailController,
              text: 'Enter your email',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'enter your email';
                }
                return null;
              },
            ),
            Gap(40),
            DefaultBottom(
              text: 'Send Code',
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  pushReplacementTo(context, AppRoutes.otp);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
