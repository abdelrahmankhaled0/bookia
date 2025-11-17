import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:bookia/core/widgets/default_form_filed.dart';
import 'package:bookia/core/widgets/default_show_dialog.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_states.dart';
import 'package:bookia/features/auth/presentations/widgets/default_social_login_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildLoginBody extends StatelessWidget {
  const BuildLoginBody({
    super.key,
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required GlobalKey<FormState> formKey,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = AuthCubit.get(context);
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Form(
          key: cubit.formKey,
          child: BlocListener<AuthCubit, AuthStates>(
            listener: (context, state) {
              if (state is AuthLoadingLoginState) {
                showLoadingDialog(context);
              } else if (state is AuthErrorLoginState) {
                pop(context);
                showDefaultDialog(context, 'something is not true');
              } else if (state is AuthSuccessLoginState) {
                pop(context);
                pushReplacementTo(context, AppRoutes.layout);
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back! Glad\nto see you, Again!',
                  style: TextStyles.textStyle30,
                ),

                Gap(32),
                DefaultFormFiled(
                  controller: cubit.emailController,
                  text: 'Enter your email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter correct email';
                    }
                    return null;
                  },
                ),
                Gap(15),
                DefaultPasswordFormFiled(
                  controller: cubit.passwordController,
                  text: 'Enter your password',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter your password';
                    }
                    return null;
                  },
                  suffixIcon: Padding(
                    padding: const EdgeInsets.only(right: 17.0),
                    child: SvgPicture.asset(AppImages.eyeIconSvg),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      pushReplacementTo(context, AppRoutes.forgetPassword);
                    },
                    child: Text('Forgot Password?'),
                  ),
                ),
                Gap(30),
                DefaultBottom(
                  text: 'Login',
                  onPressed: () {
                    if (cubit.formKey.currentState!.validate()) {
                      AuthCubit.get(context).login();
                    }
                  },
                ),
                Gap(34),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    Gap(45),
                    Text(
                      'Or',
                      style: TextStyles.textStyle14.copyWith(
                        color: AppColors.darkGrayColor,
                      ),
                    ),
                    Gap(45),
                    Expanded(child: Divider()),
                  ],
                ),
                Gap(21),
                DefaultSocialLoginBottom(
                  text: 'Sign in with Google',
                  onPressed: () {},
                  icon: SvgPicture.asset(AppImages.googleIconSvg),
                ),
                Gap(15),
                DefaultSocialLoginBottom(
                  text: 'Sign in with Apple',
                  icon: SvgPicture.asset(AppImages.appleIconSvg),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
