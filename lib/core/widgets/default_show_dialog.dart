import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

enum DialogType { success, erroe, info }

showDefaultDialog(
  BuildContext context,
  String massage, [
  DialogType type = DialogType.erroe,
]) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 3),
      content: Text(massage),
      backgroundColor: type == DialogType.erroe
          ? AppColors.errorColor
          : AppColors.primaryColor,
    ),
  );
}

showLoadingDialog(context) {
  showDialog(
    context: context,
    builder: (context) => Center(child: Lottie.asset(AppImages.loadingIcon)),
  );
}
