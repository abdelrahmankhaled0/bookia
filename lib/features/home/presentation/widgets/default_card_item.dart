import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class DefaultCardItem extends StatelessWidget {
  const DefaultCardItem({super.key, this.allProduct});

  final AllProduct? allProduct;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, AppRoutes.details, extra: allProduct);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: allProduct?.id ?? '',
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(8),
                  child: Image.network(
                    allProduct?.image ?? '',
                    width: double.infinity,
                    height: 170,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Gap(6),
              Expanded(
                child: Text(
                  '${allProduct?.name}',
                  style: TextStyles.textStyle18,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Gap(6),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$${allProduct?.price} ',
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          decorationColor: AppColors.grayColor,
                          color: AppColors.grayColor,
                        ),
                      ),
                      Text('\$${allProduct?.priceAfterDiscount}'),
                    ],
                  ),
                  Spacer(),
                  SizedBox(
                    height: 27,
                    width: 72,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(4),
                        ),
                        backgroundColor: AppColors.darkColor,
                        foregroundColor: AppColors.backgroundColor,
                      ),
                      onPressed: () {},
                      child: Text('Buy'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
