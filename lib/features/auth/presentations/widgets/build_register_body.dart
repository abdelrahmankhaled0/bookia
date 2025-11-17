import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:bookia/core/widgets/default_form_filed.dart';
import 'package:bookia/core/widgets/default_show_dialog.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routes/routes.dart';

class BuildRegisterBody extends StatelessWidget {
  const BuildRegisterBody({
    super.key,
    required this.formKey,
    required this.userNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController userNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is AuthLoadingRegisterState) {
          showLoadingDialog(context);
        } else if (state is AuthErrorRegisterState) {
          Navigator.pop(context);
          showDefaultDialog(context, 'something is not true');
        } else if (state is AuthSuccessRegisterState) {
          Navigator.pop(context);
          showDefaultDialog(context, 'email added', DialogType.success);
          pushReplacementTo(context, AppRoutes.login);
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Text(
                  'Hello! Register to get started',
                  style: TextStyles.textStyle30.copyWith(
                    color: AppColors.darkColor,
                  ),
                ),
                Gap(32),
                DefaultFormFiled(
                  controller: userNameController,
                  text: 'Username',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter correct user name';
                    }
                    return null;
                  },
                ),
                Gap(12),
                DefaultFormFiled(
                  controller: emailController,
                  text: 'Email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter correct email';
                    }
                    return null;
                  },
                ),
                Gap(12),
                DefaultPasswordFormFiled(
                  controller: passwordController,
                  text: 'Password',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 17.0),
                    child: SvgPicture.asset(AppImages.eyeIconSvg),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter correct password';
                    }
                    return null;
                  },
                ),
                Gap(12),
                DefaultPasswordFormFiled(
                  controller: confirmPasswordController,
                  text: 'Confirm password',
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 17.0),
                    child: SvgPicture.asset(AppImages.eyeIconSvg),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter correct password';
                    }
                    return null;
                  },
                ),
                Gap(30),
                DefaultBottom(
                  text: 'Register',
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      AuthCubit.get(context).register();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
