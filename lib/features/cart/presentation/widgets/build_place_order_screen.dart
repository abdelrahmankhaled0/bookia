import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/app_regex.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_form_filed.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/cart/presentation/widgets/selected_governrates.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';

class BuildPlaceOrderScreen extends StatelessWidget {
  const BuildPlaceOrderScreen({
    super.key,
    required this.cubit,
    required this.total,
  });

  final CartCubit cubit;
  final String total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Place Your Order', style: TextStyles.textStyle30),
                Text(
                  'Don\'t worry! It occurs. Please enter the email address linked with your account.',
                  style: TextStyles.textStyle16.copyWith(
                    color: AppColors.grayColor,
                  ),
                ),
                const Gap(25),
                DefaultFormFiled(
                  type: TextInputType.text,
                  controller: cubit.nameController,
                  text: "Full Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your name';
                    } else {
                      return null;
                    }
                  },
                ),
                const Gap(12),
                DefaultFormFiled(
                  type: TextInputType.emailAddress,
                  controller: cubit.emailController,
                  text: "Email",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your email';
                    } else if (!AppRegex.isValidEmail(value)) {
                      return 'Enter valid email';
                    } else {
                      return null;
                    }
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(RegExp(r"\s")),
                  ],
                ),
                const Gap(12),
                DefaultFormFiled(
                  controller: cubit.addressController,
                  type: TextInputType.text,
                  text: "Address",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your address';
                    } else {
                      return null;
                    }
                  },
                ),
                const Gap(12),
                DefaultFormFiled(
                  type: TextInputType.phone,
                  controller: cubit.phoneController,
                  text: "Phone",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your phone';
                    } else if (!AppRegex.isValidEgyPhoneNum(value)) {
                      return 'Enter valid phone';
                    } else {
                      return null;
                    }
                  },
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(11),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
                const Gap(12),
                DefaultFormFiled(
                  readOnly: true,
                  controller: cubit.governmentController,
                  text: "Governorate",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your government';
                    } else {
                      return null;
                    }
                  },
                  suffixIcon: Icon(Icons.keyboard_arrow_down_outlined),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => SelectedGovernrates(cubit: cubit),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            Text(
              'Total:',
              style: TextStyles.textStyle20.copyWith(
                color: AppColors.grayColor,
              ),
            ),
            const Spacer(),
            Text('\$${total}', style: TextStyles.textStyle20),
          ],
        ),
      ],
    );
  }
}
