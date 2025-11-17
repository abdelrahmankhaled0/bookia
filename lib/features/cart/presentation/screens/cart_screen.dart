import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/cart/presentation/widgets/default_cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit()..getCart(),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text('My Cart', style: TextStyles.textStyle24),
            automaticallyImplyLeading: false,
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: DefaultCart(),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: DefaultBottom(
              text: 'Checkout',
              onPressed: () {
                context.read<CartCubit>().checkout();
              },
              textStyle: TextStyles.textStyle20,
            ),
          ),
        ),
      ),
    );
  }
}
