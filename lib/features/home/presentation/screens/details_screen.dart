import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_arrow_back.dart';
import 'package:bookia/core/widgets/default_show_dialog.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/cubit/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, this.allProduct});

  final AllProduct? allProduct;

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeStates>(
      listener: (context, state) {
        if (state is HomeLoadingState) {
          showLoadingDialog(context);
        } else if (state is HomeSuccessState) {
          pop(context);
          showDefaultDialog(
            context,
            '${allProduct?.name} Added to Wishlist',
            DialogType.success,
          );
        } else if (state is HomeErrorState) {
          pop(context);
          showDefaultDialog(context, 'Failed Added');
        } else if (state is CartLoadingState) {
          showLoadingDialog(context);
        } else if (state is CartSuccessState) {
          pop(context);
          showDefaultDialog(context, 'Added To Cart', DialogType.success);
        } else if (state is CartErrorState) {
          pop(context);
          showDefaultDialog(context, 'Something Error');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: DefaultArrowBack(),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () {
                HomeCubit.get(
                  context,
                ).addToWishlist(productId: allProduct?.id ?? 0);
              },
              icon: SvgPicture.asset('assets/icons/Bookmark.svg'),
            ),
          ],
        ),

        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Center(
                  child: Hero(
                    tag: allProduct?.id ?? '',
                    child: GestureDetector(
                      onTap: () {
                        pop(context);
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(8),
                        child: Image.network(
                          allProduct?.image ?? '',
                          width: 185,
                          height: 270,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(11),
                Text(
                  allProduct?.name ?? '',
                  style: TextStyles.textStyle30,
                  textAlign: TextAlign.center,
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    allProduct?.category ?? '',
                    style: TextStyles.textStyle15.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Gap(16),
                Text(
                  allProduct?.description ?? '',
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SafeArea(
            child: SizedBox(
              height: 70,
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(
                        '\$${allProduct?.price ?? ''}',
                        style: TextStyle(
                          fontSize: 22,
                          color: AppColors.grayColor,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: AppColors.grayColor,
                        ),
                      ),
                      Text(
                        '\$${allProduct?.priceAfterDiscount ?? ''}',
                        style: TextStyles.textStyle24,
                      ),
                    ],
                  ),
                  Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkColor,
                      foregroundColor: AppColors.backgroundColor,
                      fixedSize: Size(210, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    onPressed: () {
                      HomeCubit.get(
                        context,
                      ).addToCart(productId: allProduct?.id ?? 0);
                    },
                    child: Text('Add To Cart', style: TextStyles.textStyle20),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
