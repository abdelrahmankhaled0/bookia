import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/product.dart';
import 'package:flutter/material.dart';

class DefaultWishlistCard extends StatelessWidget {
  const DefaultWishlistCard({
    super.key,
    required this.product,
    required this.onDelete,
  });

  final Product product;
  final Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      onDismissed: (direction) {
        onDelete();
      },
      background: Container(
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Spacer(),
              Icon(Icons.delete, color: Colors.white),
            ],
          ),
        ),
      ),
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        width: double.infinity,
        height: 145,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  product.image ?? '',
                  fit: BoxFit.cover,
                  width: 100,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(product.name ?? '', style: TextStyles.textStyle18),
                    Text('\$${product.price}', style: TextStyles.textStyle16),
                    Text(
                      product.description ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.textStyle12.copyWith(
                        color: AppColors.grayColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
