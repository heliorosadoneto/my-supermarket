import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/theme/app_text_theme.dart';
import 'package:app_supermercado/features/cart/domain/entities/cart_item.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart_cubit.dart';

class CartItemTile extends StatelessWidget {
  const CartItemTile({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingSm),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingSm),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusSm),
              child: SizedBox(
                width: 72,
                height: 72,
                child: CachedNetworkImage(
                  imageUrl: item.product.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => const Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.paddingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: Theme.of(context).textTheme.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'R\$${item.product.price.toStringAsFixed(2)} / ${item.product.unit}',
                    style: AppTextTheme.priceStyle.copyWith(fontSize: 14),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline, size: 20),
                        onPressed: () {
                          if (item.quantity <= 1) {
                            context.read<CartCubit>().updateQuantity(
                                item.product.id, 0);
                          } else {
                            context.read<CartCubit>().updateQuantity(
                                item.product.id, item.quantity - 1);
                          }
                        },
                      ),
                      Text('${item.quantity}'),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline, size: 20),
                        onPressed: () {
                          context.read<CartCubit>().updateQuantity(
                              item.product.id, item.quantity + 1);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              'R\$${item.subtotal.toStringAsFixed(2)}',
              style: AppTextTheme.priceStyle.copyWith(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
