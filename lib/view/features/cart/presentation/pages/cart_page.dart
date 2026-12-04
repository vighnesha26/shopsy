import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../global/shared_widget/grocery_product_artwork.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../dashboard/data/models/custom_product_card_model.dart';
import '../../../dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../../dashboard/presentation/bloc/dashboard_event.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  String _formatCartTotal(List<CustomProductCardModel> items) {
    if (items.isEmpty) return '\$0.00';
    final hasRupee = items.any((e) => e.displayPrice.startsWith('₹'));
    final total = items.fold<double>(
      0,
      (sum, item) => sum + item.numericUnitPrice * item.quantity,
    );
    if (hasRupee && items.every((e) => e.displayPrice.startsWith('₹'))) {
      return '₹${total.toStringAsFixed(0)}';
    }
    return '\$${total.toStringAsFixed(2)}';
  }

  void _syncDashboardRemoval(BuildContext context, String title) {
    final dashBloc = context.read<DashboardBloc>();
    final idx = dashBloc.state.customProductCardList
        .indexWhere((item) => item.title == title && item.isAddedToCart);
    if (idx != -1) {
      dashBloc.add(DashboardAddToCartEvent(index: idx));
    }
  }

  void _syncDashboardQuantity(
    BuildContext context,
    String title,
    int newQuantity,
  ) {
    final dashBloc = context.read<DashboardBloc>();
    final idx = dashBloc.state.customProductCardList
        .indexWhere((item) => item.title == title);
    if (idx != -1) {
      dashBloc.add(
        DashboardSetCartQuantityEvent(index: idx, quantity: newQuantity),
      );
    }
  }

  void _openCheckoutSheet(
    BuildContext context,
    List<CustomProductCardModel> items,
  ) {
    final totalText = _formatCartTotal(items);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return _CheckoutModalSheet(
          totalText: totalText,
          onPlaceOrder: () {
            Navigator.of(sheetContext).pop();
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  backgroundColor: NectarColors.primaryGreen,
                  content: Text('Order placed! Your groceries are on the way.'),
                ),
              );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final items = state.customProductCardList;
        return Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 16, bottom: 18),
              child: Text(
                'My Cart',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: NectarColors.darkInk,
                ),
              ),
            ),
            const Divider(height: 1, thickness: 1, color: NectarColors.cardBorder),
            if (items.isEmpty)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 64,
                        color: NectarColors.mutedGray,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your cart is empty',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: NectarColors.darkInk,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Tap + on any grocery item to add it here',
                        style: TextStyle(
                          fontSize: 14,
                          color: NectarColors.mutedGray,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Divider(
                    height: 1,
                    thickness: 1,
                    color: NectarColors.cardBorder,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GroceryProductArtwork(
                            imageString: item.imageString,
                            artworkKey: item.artworkKey,
                            width: 70,
                            height: 65,
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: NectarColors.darkInk,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<CartBloc>()
                                            .add(RemoveFromCart(index));
                                        _syncDashboardRemoval(
                                            context, item.title);
                                      },
                                      borderRadius: BorderRadius.circular(12),
                                      child: const Padding(
                                        padding: EdgeInsets.all(4),
                                        child: Icon(
                                          Icons.close_rounded,
                                          size: 20,
                                          color: Color(0xFFB3B3B3),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.formattedSubtitle,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: NectarColors.mutedGray,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    _CartStepButton(
                                      icon: Icons.remove_rounded,
                                      iconColor: item.quantity > 1
                                          ? NectarColors.primaryGreen
                                          : const Color(0xFFB3B3B3),
                                      borderColor: const Color(0xFFF0F0F0),
                                      onTap: () {
                                        if (item.quantity > 1) {
                                          context
                                              .read<CartBloc>()
                                              .add(DecrementQuantity(index));
                                          _syncDashboardQuantity(
                                            context,
                                            item.title,
                                            item.quantity - 1,
                                          );
                                        }
                                      },
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14),
                                      child: Text(
                                        '${item.quantity}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: NectarColors.darkInk,
                                        ),
                                      ),
                                    ),
                                    _CartStepButton(
                                      icon: Icons.add_rounded,
                                      iconColor: NectarColors.primaryGreen,
                                      borderColor: NectarColors.cardBorder,
                                      onTap: () {
                                        context
                                            .read<CartBloc>()
                                            .add(IncrementQuantity(index));
                                        _syncDashboardQuantity(
                                          context,
                                          item.title,
                                          item.quantity + 1,
                                        );
                                      },
                                    ),
                                    const Spacer(),
                                    Text(
                                      item.formatTotalPrice(item.quantity),
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: NectarColors.darkInk,
                                      ),
                                    ),
                                  ],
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
              const Divider(
                  height: 1, thickness: 1, color: NectarColors.cardBorder),
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 14, 25, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 67,
                  child: ElevatedButton(
                    onPressed: () => _openCheckoutSheet(context, items),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NectarColors.primaryGreen,
                      foregroundColor: NectarColors.backgroundLight,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(19),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Text(
                          'Go to Checkout',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: NectarColors.backgroundLight,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF489E67),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              _formatCartTotal(items),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: NectarColors.backgroundLight,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CartStepButton extends StatelessWidget {
  const _CartStepButton({
    required this.icon,
    required this.iconColor,
    required this.borderColor,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        width: 45.67,
        height: 45.67,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}

class _CheckoutModalSheet extends StatefulWidget {
  const _CheckoutModalSheet({
    required this.totalText,
    required this.onPlaceOrder,
  });

  final String totalText;
  final VoidCallback onPlaceOrder;

  @override
  State<_CheckoutModalSheet> createState() => _CheckoutModalSheetState();
}

class _CheckoutModalSheetState extends State<_CheckoutModalSheet> {
  String _deliveryMethod = 'Select Method';
  String _promoLabel = 'Pick discount';

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    return Container(
      decoration: const BoxDecoration(
        color: NectarColors.searchFill,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: EdgeInsets.fromLTRB(25, 24, 25, bottomPad > 0 ? bottomPad : 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Checkout',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: NectarColors.darkInk,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.close_rounded,
                  color: NectarColors.darkInk,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Divider(
            height: 1,
            color: NectarColors.cardBorder.withValues(alpha: 0.7),
          ),
          _CheckoutRow(
            label: 'Delivery',
            valueText: _deliveryMethod,
            onTap: () {
              setState(() {
                _deliveryMethod = _deliveryMethod == 'Express 1-Hour'
                    ? 'Standard'
                    : 'Express 1-Hour';
              });
            },
          ),
          _CheckoutRow(
            label: 'Payment',
            trailingWidget: Container(
              width: 24,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF3D6DEB),
                borderRadius: BorderRadius.circular(3),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.credit_card_rounded,
                size: 12,
                color: Colors.white,
              ),
            ),
            onTap: () {},
          ),
          _CheckoutRow(
            label: 'Promo Code',
            valueText: _promoLabel,
            onTap: () {
              setState(() {
                _promoLabel =
                    _promoLabel == 'NECTAR10' ? 'Pick discount' : 'NECTAR10';
              });
            },
          ),
          _CheckoutRow(
            label: 'Total Cost',
            valueText: widget.totalText,
            onTap: () {},
          ),
          const SizedBox(height: 18),
          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: NectarColors.mutedGray,
                height: 1.5,
              ),
              children: [
                TextSpan(text: 'By placing an order you agree to our\n'),
                TextSpan(
                  text: 'Terms',
                  style: TextStyle(
                    color: NectarColors.darkInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: ' And '),
                TextSpan(
                  text: 'Conditions',
                  style: TextStyle(
                    color: NectarColors.darkInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 67,
            child: ElevatedButton(
              onPressed: widget.onPlaceOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: NectarColors.primaryGreen,
                foregroundColor: NectarColors.offWhiteButtonText,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(19),
                ),
              ),
              child: const Text(
                'Place Order',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: NectarColors.offWhiteButtonText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutRow extends StatelessWidget {
  const _CheckoutRow({
    required this.label,
    this.valueText,
    this.trailingWidget,
    required this.onTap,
  });

  final String label;
  final String? valueText;
  final Widget? trailingWidget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: NectarColors.mutedGray,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: trailingWidget ??
                        Text(
                          valueText ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: NectarColors.darkInk,
                          ),
                        ),
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: NectarColors.darkInk,
                  size: 22,
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: NectarColors.cardBorder.withValues(alpha: 0.7),
          ),
        ],
      ),
    );
  }
}
