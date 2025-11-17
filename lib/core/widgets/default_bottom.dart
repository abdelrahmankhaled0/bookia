import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/text_styles.dart';

class DefaultBottom extends StatelessWidget {
  const DefaultBottom({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 56,
    this.bgColor = AppColors.primaryColor,
    this.fgColor = AppColors.backgroundColor,
    this.borderColor,
    this.textStyle,
  });

  final String text;

  final Function() onPressed;

  final double width;

  final double height;

  final Color bgColor;

  final Color fgColor;

  final Color? borderColor;

  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          side: BorderSide(
            width: 1,
            color: borderColor != null
                ? AppColors.darkColor
                : Colors.transparent,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
          backgroundColor: bgColor,
          foregroundColor: fgColor,
        ),
        onPressed: onPressed,
        child: Text(text, style: TextStyles.textStyle15),
      ),
    );
  }
}
