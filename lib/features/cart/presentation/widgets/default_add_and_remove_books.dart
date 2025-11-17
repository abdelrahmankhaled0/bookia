import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/core/widgets/default_show_dialog.dart';
import 'package:bookia/features/cart/data/models/response/cart_response/cart_item.dart';
import 'package:flutter/material.dart';

class DefaultAddAndRemoveBooks extends StatelessWidget {
  const DefaultAddAndRemoveBooks({
    super.key,
    this.item,
    required this.onUpdate,
  });
  final CartItem? item;
  final Function(int) onUpdate;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if ((item?.itemQuantity ?? 1) > 1) {
                var newQuantity = (item?.itemQuantity ?? 1) - 1;
                onUpdate(newQuantity);
              } else {
                showDefaultDialog(context, 'Minimum Choise is One');
              }
            },
            style: IconButton.styleFrom(
              fixedSize: const Size(30, 30),
              backgroundColor: AppColors.fillColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
                side: BorderSide(color: AppColors.borderColor, width: 1),
              ),
            ),

            icon: const Icon(Icons.remove),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text(
              (item?.itemQuantity ?? 01).toString(),
              style: TextStyles.textStyle18,
            ),
          ),
          IconButton(
            onPressed: () {
              if ((item?.itemQuantity ?? 1) < (item?.itemProductStock ?? 1)) {
                var newQuantity = (item?.itemQuantity ?? 1) + 1;
                onUpdate(newQuantity);
              } else {
                showDefaultDialog(
                  context,
                  'Unfortunately,This Choise Out Of Stock',
                );
              }
            },
            style: IconButton.styleFrom(
              fixedSize: const Size(30, 30),
              backgroundColor: AppColors.fillColor,
              side: BorderSide(color: AppColors.borderColor, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),

            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
