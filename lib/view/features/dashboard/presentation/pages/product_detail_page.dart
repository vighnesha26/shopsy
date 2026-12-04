import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../global/shared_widget/grocery_product_artwork.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../../data/models/custom_product_card_model.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';

@RoutePage()
class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({
    super.key,
    required this.productIndex,
  });

  final int productIndex;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final PageController _imagePageController = PageController();
  int _activeImageIndex = 0;
  late int _quantity;
  bool _isDetailExpanded = true;
  bool _isNutritionExpanded = false;
  bool _isReviewExpanded = false;
  bool _initializedQty = false;

  @override
  void dispose() {
    _imagePageController.dispose();
    super.dispose();
  }

  void _syncInitialQuantity(CustomProductCardModel product) {
    if (!_initializedQty) {
      _quantity = product.quantity > 0 ? product.quantity : 1;
      _initializedQty = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final products = state.customProductCardList;
        if (widget.productIndex < 0 || widget.productIndex >= products.length) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: NectarColors.darkInk),
                onPressed: () => context.router.maybePop(),
              ),
            ),
            body: const Center(child: Text('Product not found')),
          );
        }

        final product = products[widget.productIndex];
        _syncInitialQuantity(product);

        return Scaffold(
          backgroundColor: NectarColors.surfaceWhite,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeroHeader(context, product),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    product.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: NectarColors.darkInk,
                                      letterSpacing: 0.1,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    context.read<DashboardBloc>().add(
                                          DashboardAddToWishlistEvent(
                                            index: widget.productIndex,
                                          ),
                                        );
                                  },
                                  tooltip: 'Favourite',
                                  icon: Icon(
                                    product.isWishlisted
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    size: 24,
                                    color: product.isWishlisted
                                        ? NectarColors.carrotOrange
                                        : NectarColors.mutedGray,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.formattedSubtitle,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: NectarColors.mutedGray,
                              ),
                            ),
                            const SizedBox(height: 26),
                            Row(
                              children: [
                                _QuantityControls(
                                  quantity: _quantity,
                                  onDecrement: () {
                                    if (_quantity > 1) {
                                      setState(() => _quantity--);
                                    }
                                  },
                                  onIncrement: () {
                                    setState(() => _quantity++);
                                  },
                                ),
                                const Spacer(),
                                Text(
                                  product.formatTotalPrice(_quantity),
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    color: NectarColors.darkInk,
                                    letterSpacing: 0.1,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            _SectionDivider(),
                            _ExpandableDetailRow(
                              title: 'Product Detail',
                              isExpanded: _isDetailExpanded,
                              onTap: () {
                                setState(() =>
                                    _isDetailExpanded = !_isDetailExpanded);
                              },
                              expandedChild: Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  product.formattedDescription,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: NectarColors.mutedGray,
                                    height: 1.62,
                                  ),
                                ),
                              ),
                            ),
                            _SectionDivider(),
                            _ExpandableDetailRow(
                              title: 'Nutritions',
                              isExpanded: _isNutritionExpanded,
                              useChevronRightWhenClosed: true,
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEBEBEB),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Text(
                                  product.nutritionBadge,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: NectarColors.mutedGray,
                                  ),
                                ),
                              ),
                              onTap: () {
                                setState(() => _isNutritionExpanded =
                                    !_isNutritionExpanded);
                              },
                              expandedChild: const Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: Text(
                                  'Calories: 52 kcal • Carbs: 14g • Fiber: 2.4g • Vitamin C: 8% DV per 100g serving.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: NectarColors.mutedGray,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            _SectionDivider(),
                            _ExpandableDetailRow(
                              title: 'Review',
                              isExpanded: _isReviewExpanded,
                              useChevronRightWhenClosed: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(
                                  5,
                                  (_) => const Padding(
                                    padding: EdgeInsets.only(left: 2),
                                    child: Icon(
                                      Icons.star_rounded,
                                      size: 16,
                                      color: NectarColors.carrotOrange,
                                    ),
                                  ),
                                ),
                              ),
                              onTap: () {
                                setState(() =>
                                    _isReviewExpanded = !_isReviewExpanded);
                              },
                              expandedChild: const Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: Text(
                                  '4.9 / 5.0 (128 verified customer reviews) — Fresh quality and fast delivery.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: NectarColors.mutedGray,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _buildBottomBasketButton(context, product),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeroHeader(
    BuildContext context,
    CustomProductCardModel product,
  ) {
    return Container(
      height: 345,
      decoration: const BoxDecoration(
        color: NectarColors.searchFill,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      context.router.maybePop();
                    },
                    tooltip: 'Back',
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: NectarColors.darkInk,
                      size: 20,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            duration: const Duration(milliseconds: 1200),
                            backgroundColor: NectarColors.darkInk,
                            content: Text('Shared ${product.title}'),
                          ),
                        );
                    },
                    tooltip: 'Share',
                    icon: const Icon(
                      Icons.ios_share_rounded,
                      color: NectarColors.darkInk,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _imagePageController,
                itemCount: 3,
                onPageChanged: (index) {
                  setState(() => _activeImageIndex = index);
                },
                itemBuilder: (context, index) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GroceryProductArtwork(
                          imageString: product.imageString,
                          artworkKey: product.artworkKey,
                          width: 220,
                          height: 185,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 140,
                          height: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 16,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  final active = index == _activeImageIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    width: active ? 16 : 3.5,
                    height: 3.5,
                    decoration: BoxDecoration(
                      color: active
                          ? NectarColors.primaryGreen
                          : const Color(0xFFB3B3B3),
                      borderRadius: BorderRadius.circular(13),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBasketButton(
    BuildContext context,
    CustomProductCardModel product,
  ) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(25, 8, 25, bottomPad > 0 ? bottomPad : 20),
      child: SizedBox(
        width: double.infinity,
        height: 67,
        child: ElevatedButton(
          onPressed: () {
            context.read<DashboardBloc>().add(
                  DashboardSetCartQuantityEvent(
                    index: widget.productIndex,
                    quantity: _quantity,
                  ),
                );
            context.read<CartBloc>().add(CartAddEvent());
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  duration: const Duration(milliseconds: 1400),
                  backgroundColor: NectarColors.darkInk,
                  content: Text(
                    'Added $_quantity x ${product.title} to basket',
                  ),
                ),
              );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: NectarColors.primaryGreen,
            foregroundColor: NectarColors.offWhiteButtonText,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(19),
            ),
          ),
          child: const Text(
            'Add To Basket',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: NectarColors.offWhiteButtonText,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuantityControls extends StatelessWidget {
  const _QuantityControls({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onDecrement,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.only(right: 14, top: 8, bottom: 8),
          icon: Icon(
            Icons.remove_rounded,
            color: quantity > 1
                ? NectarColors.primaryGreen
                : const Color(0xFFB3B3B3),
            size: 24,
          ),
        ),
        Container(
          width: 45.67,
          height: 45.67,
          decoration: BoxDecoration(
            border: Border.all(color: NectarColors.cardBorder, width: 1),
            borderRadius: BorderRadius.circular(17),
          ),
          alignment: Alignment.center,
          child: Text(
            '$quantity',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: NectarColors.darkInk,
            ),
          ),
        ),
        IconButton(
          onPressed: onIncrement,
          constraints: const BoxConstraints(),
          padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
          icon: const Icon(
            Icons.add_rounded,
            color: NectarColors.primaryGreen,
            size: 24,
          ),
        ),
      ],
    );
  }
}

class _SectionDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: NectarColors.cardBorder.withValues(alpha: 0.7),
    );
  }
}

class _ExpandableDetailRow extends StatelessWidget {
  const _ExpandableDetailRow({
    required this.title,
    required this.isExpanded,
    required this.onTap,
    required this.expandedChild,
    this.trailing,
    this.useChevronRightWhenClosed = false,
  });

  final String title;
  final bool isExpanded;
  final VoidCallback onTap;
  final Widget expandedChild;
  final Widget? trailing;
  final bool useChevronRightWhenClosed;

  @override
  Widget build(BuildContext context) {
    final chevronIcon = isExpanded
        ? Icons.keyboard_arrow_down_rounded
        : (useChevronRightWhenClosed
            ? Icons.chevron_right_rounded
            : Icons.keyboard_arrow_down_rounded);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: NectarColors.darkInk,
                    ),
                  ),
                ),
                if (trailing != null) ...[
                  trailing!,
                  const SizedBox(width: 12),
                ],
                Icon(
                  chevronIcon,
                  color: NectarColors.darkInk,
                  size: 22,
                ),
              ],
            ),
            if (isExpanded) expandedChild,
          ],
        ),
      ),
    );
  }
}
