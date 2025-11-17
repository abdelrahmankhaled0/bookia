import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:bookia/features/home/presentation/widgets/default_card_item.dart';
import 'package:flutter/material.dart';

class DefaultGridView extends StatelessWidget {
  const DefaultGridView({super.key, this.allproducts});

  final List<AllProduct>? allproducts;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: allproducts?.length ?? 0,
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 300,
      ),
      itemBuilder: (context, index) {
        return DefaultCardItem(allProduct: allproducts?[index]);
      },
    );
  }
}
