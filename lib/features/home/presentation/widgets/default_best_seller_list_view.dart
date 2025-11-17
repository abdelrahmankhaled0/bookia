import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class DefaultBestSellerListView extends StatelessWidget {
  const DefaultBestSellerListView({super.key, this.products});

  final List<Product>? products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: products?.length ?? 0,
        separatorBuilder: (context, index) => const Gap(10),
        itemBuilder: (context, index) {
          final item = products?[index];
          return Container(
            width: 160,
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item?.image ?? '',
                      width: 140,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Gap(6),
                  Text(
                    item?.name ?? '',
                    style: TextStyles.textStyle18,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(6),
                  Expanded(
                    child: Row(
                      children: [
                        Text('\$${item?.price ?? ''}'),
                        const Spacer(),
                        SizedBox(
                          height: 27,
                          width: 72,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              backgroundColor: AppColors.darkColor,
                              foregroundColor: AppColors.backgroundColor,
                            ),
                            onPressed: () {},
                            child: const Text('Buy'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
