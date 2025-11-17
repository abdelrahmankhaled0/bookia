import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_show_dialog.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_states.dart';
import 'package:bookia/features/cart/presentation/widgets/bulid_cart_item.dart';
import 'package:bookia/features/cart/presentation/widgets/empty_cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class DefaultCart extends StatelessWidget {
  const DefaultCart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartCubit, CartStates>(
      listener: (context, state) {
        if (state is CheckoutLoadingState) {
          showLoadingDialog(context);
        } else if (state is CheckoutSuccessState) {
          var total = context.read<CartCubit>().cartResponse?.data?.total ?? "";
          pop(context);
          pushTo(context, AppRoutes.placeOrder, extra: total);
        } else if (state is CheckoutErrorState) {
          showDefaultDialog(context, 'Something is wrong', DialogType.erroe);
        }
      },
      builder: (context, state) {
        var cubit = context.read<CartCubit>();
        var books = cubit.cartResponse?.data?.cartItems ?? [];
        if (state is CartErrorState || state is CartLoadingState) {
          return Center(child: Lottie.asset(AppImages.loadingIcon));
        } else if (books.isEmpty) {
          return EmptyCart();
        } else {
          return Column(
            children: [
              BulidCartItem(books: books, cubit: cubit),
              Padding(
                padding: const EdgeInsets.only(right: 10.0, left: 10, top: 10),
                child: Row(
                  children: [
                    Text(
                      'Total:',
                      style: TextStyles.textStyle20.copyWith(
                        color: AppColors.grayColor,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '\$${cubit.cartResponse?.data?.total ?? ''}',
                      style: TextStyles.textStyle20,
                    ),
                  ],
                ),
              ),
            ],
          );
        }
      },
    );
  }
}
