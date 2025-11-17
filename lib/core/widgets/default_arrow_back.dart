import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_images.dart';
import '../routes/navigations.dart';

class DefaultArrowBack extends StatelessWidget {
  const DefaultArrowBack({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pop(context);
      },
      child: SvgPicture.asset(AppImages.arrowBackSvg),
    );
  }
}
