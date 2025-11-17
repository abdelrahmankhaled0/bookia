import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/widgets/default_arrow_back.dart';
import 'package:bookia/core/widgets/default_bottom_nav_bar.dart';
import 'package:bookia/features/auth/presentations/widgets/build_forget_password_body.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  var emailController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: DefaultArrowBack(),
        automaticallyImplyLeading: false,
      ),

      body: BuildForgetPasswordBody(
        formKey: formKey,
        emailController: emailController,
      ),

      bottomNavigationBar: DefaultBottomNavigationBar(
        textOfBottom: 'Login Now',
        text: 'Remember Password?',
        onPressed: () {
          pushReplacementTo(context, AppRoutes.login);
        },
      ),
    );
  }
}
