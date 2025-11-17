import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/widgets/default_arrow_back.dart';
import 'package:bookia/core/widgets/default_bottom_nav_bar.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presentations/widgets/build_register_body.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AuthCubit.get(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: DefaultArrowBack(),
      ),
      body: BuildRegisterBody(
        formKey: cubit.formKey,
        userNameController: cubit.userNameController,
        emailController: cubit.emailController,
        passwordController: cubit.passwordController,
        confirmPasswordController: cubit.confirmPasswordController,
      ),
      bottomNavigationBar: DefaultBottomNavigationBar(
        textOfBottom: 'Login Now',
        text: 'Already have an account?',
        onPressed: () {
          pushReplacementTo(context, AppRoutes.login);
        },
      ),
    );
  }
}
