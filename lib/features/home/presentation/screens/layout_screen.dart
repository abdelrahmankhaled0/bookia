import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/features/cart/presentation/screens/cart_screen.dart';
import 'package:bookia/features/home/presentation/widgets/default_icon_nav_bar.dart';
import 'package:bookia/features/wish_list/presentation/screens/wishlist_screen.dart';
import 'package:bookia/features/home/presentation/screens/layout_screens/home_screen.dart';
import 'package:bookia/features/home/presentation/screens/layout_screens/profile_screen.dart';

import 'package:flutter/material.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
    WishListScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0.0,
        type: BottomNavigationBarType.fixed,

        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: NavIcon(
              isSelected: currentIndex == 0,
              icon: AppImages.homeIconSvg,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: NavIcon(
              isSelected: currentIndex == 1,
              icon: AppImages.bookMarkIconSvg,
            ),
            label: 'Book Mark',
          ),
          BottomNavigationBarItem(
            icon: NavIcon(
              isSelected: currentIndex == 2,
              icon: AppImages.categoryIconSvg,
            ),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: NavIcon(
              isSelected: currentIndex == 3,
              icon: AppImages.profileIconSvg,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
