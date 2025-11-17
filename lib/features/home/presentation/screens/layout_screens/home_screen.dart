import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/product.dart';
import 'package:bookia/features/home/data/models/response/slider_response/slider.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/cubit/home_states.dart';
import 'package:bookia/features/home/presentation/widgets/default_best_seller_list_view.dart';
import 'package:bookia/features/home/presentation/widgets/default_carousal_slider.dart';
import 'package:bookia/features/home/presentation/widgets/default_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.products, this.sliders, this.allproducts});

  final List<Product>? products;
  final List<SlidelModel>? sliders;
  final List<AllProduct>? allproducts;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          var cubit = HomeCubit.get(context);
          if (state is HomeLoadingState) {
            return Center(child: Lottie.asset(AppImages.loadingIcon));
          } else if (state is HomeErrorState) {
            return Center(child: Text("Error loading products"));
          }

          return Scaffold(
            appBar: AppBar(
              title: SvgPicture.asset(
                AppImages.logoSvg,
                width: 100,
                height: 30,
              ),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(AppImages.searchIconSvg),
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DefaultCarousalSlider(slider: cubit.sliders),
                    Gap(30),
                    Text('Best Seller', style: TextStyles.textStyle24),
                    Gap(15),
                    DefaultBestSellerListView(products: cubit.products),
                    Gap(30),
                    Text('All Of Stock', style: TextStyles.textStyle24),
                    Gap(15),
                    DefaultGridView(allproducts: cubit.allproducts),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
