import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_arrow_back.dart';
import 'package:bookia/core/widgets/default_bottom.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/cart/presentation/widgets/build_place_order_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class PlaceOrderScreen extends StatelessWidget {
  const PlaceOrderScreen({super.key, required this.total});

  final String total;

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CartCubit>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: DefaultArrowBack(),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: cubit.formKey,
          child: BuildPlaceOrderScreen(cubit: cubit, total: total),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: DefaultBottom(
          text: 'Submit Order',
          onPressed: () {
            if (cubit.formKey.currentState!.validate()) {}
          },
          textStyle: TextStyles.textStyle20,
        ),
      ),
    );
  }
}
