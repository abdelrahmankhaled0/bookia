import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/wish_list/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia/features/wish_list/presentation/cubit/wishlist_states.dart';
import 'package:bookia/features/wish_list/presentation/widgets/default_wishlist_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WishlistCubit()..getWishlist(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Wishlist'),
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: BlocBuilder<WishlistCubit, WishlistStates>(
            builder: (context, state) {
              var cubit = WishlistCubit.get(context);
              if (state is! WishlistSuccessState) {
                return Center(child: Lottie.asset(AppImages.loadingIcon));
              } else if (cubit.products.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppImages.bookMarkIconSvg,
                        colorFilter: ColorFilter.mode(
                          AppColors.primaryColor,
                          BlendMode.srcIn,
                        ),
                        height: 100,
                      ),
                      Gap(20),
                      Text(
                        'Your Wishlist Is Empty',
                        style: TextStyles.textStyle16.copyWith(
                          color: AppColors.darkGrayColor,
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return ListView.separated(
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return DefaultWishlistCard(
                      product: cubit.products[index],
                      onDelete: () {
                        cubit.removeFromWishlist(
                          productId: cubit.products[index].id ?? 0,
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(color: AppColors.blurGrayColor);
                  },
                  itemCount: cubit.products.length,
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
