import 'package:bookia/core/widgets/default_arrow_back.dart';
import 'package:bookia/core/widgets/default_bottom_nav_bar.dart';
import 'package:bookia/features/auth/presentations/widgets/build_otp_body.dart';
import 'package:flutter/material.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: DefaultArrowBack(),
      ),
      body: BuildOTPBody(),
      bottomNavigationBar: DefaultBottomNavigationBar(
        textOfBottom: ' Resend',
        onPressed: () {},
        text: 'Didn’t received code?',
      ),
    );
  }
}
