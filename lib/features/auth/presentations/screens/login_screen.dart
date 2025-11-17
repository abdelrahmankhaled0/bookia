import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/widgets/default_bottom_nav_bar.dart';
import 'package:bookia/features/auth/presentations/widgets/build_login_body.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/default_arrow_back.dart';
import '../cubit/auth_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AuthCubit.get(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: DefaultArrowBack(),
      ),
      body: BuildLoginBody(
        emailController: cubit.emailController,
        passwordController: cubit.passwordController,
        formKey: cubit.formKey,
      ),
      bottomNavigationBar: DefaultBottomNavigationBar(
        textOfBottom: 'Register Now',
        text: 'Don’t have an account?',
        onPressed: () {
          pushReplacementTo(context, AppRoutes.register);
        },
      ),
    );
  }
}
