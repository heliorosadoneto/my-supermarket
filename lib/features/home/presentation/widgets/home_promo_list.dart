import 'dart:async';

import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/theme/app_text_theme.dart';
import 'package:app_supermercado/features/products/domain/entities/product.dart';
import 'package:app_supermercado/features/products/presentation/widgets/product_detail_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class HomePromoList extends StatefulWidget {
  const HomePromoList({super.key, required this.products});

  final List<Product> products;

  @override
  State<HomePromoList> createState() => _HomePromoListState();
}

class _HomePromoListState extends State<HomePromoList> {
  late PageController _pageController;
  Timer? _timer;
  static const Duration _autoSlideDuration = Duration(seconds: 4);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.48);
    _startAutoSlide();
  }

  void _startAutoSlide() {
    if (widget.products.length <= 1) return;
    _timer = Timer.periodic(_autoSlideDuration, (_) {
      if (!mounted) return;
      final next = (_pageController.page?.round() ?? 0) + 1;
      final target = next >= widget.products.length ? 0 : next;
      _pageController.animateToPage(
        target,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMd),
          child: Text(
            'Em promoção',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSizes.paddingSm),
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.products.length,
            padEnds: false,
            itemBuilder: (context, index) {
              final product = widget.products[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXs),
                child: _PromoCard(
                  product: product,
                  onTap: () => showProductDetailSheet(context, product),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.paddingSm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  child: SizedBox(
                    height: 90,
                    child: CachedNetworkImage(
                      imageUrl: product.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (_, __, ___) =>
                          const Icon(Icons.image_not_supported),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                Text(
                  'R\$${product.price.toStringAsFixed(2)}',
                  style: AppTextTheme.priceStyle.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
        ),
    );
  }
}
