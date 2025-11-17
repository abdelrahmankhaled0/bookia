import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/cart/data/models/response/cart_response/cart_item.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/cart/presentation/widgets/default_add_and_remove_books.dart';
import 'package:flutter/material.dart';

class BulidCartItem extends StatelessWidget {
  const BulidCartItem({super.key, required this.books, required this.cubit});

  final List<CartItem> books;
  final CartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 120,
            height: 150,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    books[index].itemProductImage ?? '',
                    fit: BoxFit.cover,
                    width: 100,
                    height: 120,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          books[index].itemProductName ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.textStyle18.copyWith(
                            color: AppColors.darkGrayColor,
                          ),
                        ),
                        Text(
                          '\$${books[index].itemProductPriceAfterDiscount}'
                          ' ',
                          style: TextStyles.textStyle16.copyWith(
                            color: AppColors.darkColor,
                          ),
                        ),

                        DefaultAddAndRemoveBooks(
                          onUpdate: (q) {
                            cubit.upDateCart(
                              cartItemId: books[index].itemId,
                              quantity: q,
                            );
                          },
                          item: cubit.cartResponse?.data?.cartItems?[index],
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        cubit.removeFromcart(cartItemId: books[index].itemId);
                      },
                      icon: Icon(Icons.delete_forever_sharp),
                    ),

                    Text(
                      'Total : \$${books[index].itemTotal?.toStringAsFixed(1)} ',
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return Divider(color: AppColors.blurGrayColor);
        },
        itemCount: books.length,
      ),
    );
  }
}
