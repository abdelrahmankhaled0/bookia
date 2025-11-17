import 'package:bookia/core/utils/app_colors.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavIcon extends StatelessWidget {
  const NavIcon({super.key, required this.isSelected, required this.icon});

  final bool isSelected;

  final String icon;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icon,
      color: isSelected ? AppColors.primaryColor : AppColors.darkColor,
    );
  }
}
