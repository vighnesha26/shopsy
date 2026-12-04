import 'package:flutter/material.dart';

import '../../../../../global/shared_widget/grocery_product_artwork.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../../../global/utils/assets_path.dart';
import '../../data/models/custom_product_card_model.dart';

class NectarSectionHeader extends StatelessWidget {
  const NectarSectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
  });

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: NectarColors.darkInk,
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onSeeAll,
            child: const Text(
              'See all',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: NectarColors.primaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NectarPromoBannerCarousel extends StatefulWidget {
  const NectarPromoBannerCarousel({super.key});

  @override
  State<NectarPromoBannerCarousel> createState() =>
      _NectarPromoBannerCarouselState();
}

class _NectarPromoBannerCarouselState extends State<NectarPromoBannerCarousel> {
  final PageController _controller = PageController();
  int _activeIndex = 0;

  static final List<_PromoBannerItem> _banners = [
    _PromoBannerItem(
      title: 'Fresh Vegetables',
      subtitle: 'Get Up To 40% OFF',
      imagePath: AssetsPath.field2,
      accentColor: NectarColors.primaryGreen,
    ),
    _PromoBannerItem(
      title: 'Organic Rice',
      subtitle: 'Direct From Farms',
      imagePath: AssetsPath.indrayaniLarge,
      accentColor: NectarColors.pulsesTint,
    ),
    _PromoBannerItem(
      title: 'Daily Essentials',
      subtitle: 'Delivery In 1 Hour',
      imagePath: AssetsPath.field3,
      accentColor: NectarColors.carrotOrange,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 115,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: NectarColors.searchFill, width: 1),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              NectarColors.primaryGreen.withValues(alpha: 0.08),
              Colors.white,
              NectarColors.pulsesTint.withValues(alpha: 0.08),
            ],
          ),
        ),
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _banners.length,
              onPageChanged: (index) {
                setState(() => _activeIndex = index);
              },
              itemBuilder: (context, index) {
                final banner = _banners[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          banner.imagePath,
                          width: 112,
                          height: 86,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              banner.title,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: NectarColors.titleBlack,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              banner.subtitle,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: banner.accentColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_banners.length, (index) {
                  final isSelected = index == _activeIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: isSelected ? 17 : 5,
                    height: 5.5,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? NectarColors.primaryGreen
                          : NectarColors.titleBlack.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15),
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
}

class _PromoBannerItem {
  const _PromoBannerItem({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String imagePath;
  final Color accentColor;
}

class NectarCategoryPill extends StatelessWidget {
  const NectarCategoryPill({
    super.key,
    required this.title,
    required this.tintColor,
    required this.imagePath,
    this.artworkKey,
    this.width = 248,
    this.onTap,
  });

  final String title;
  final Color tintColor;
  final String imagePath;
  final String? artworkKey;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 105,
        padding: const EdgeInsets.symmetric(horizontal: 17),
        decoration: BoxDecoration(
          color: tintColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            GroceryProductArtwork(
              imageString: imagePath,
              artworkKey: artworkKey,
              width: 72,
              height: 72,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: NectarColors.categoryTitleGray,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NectarExploreCategoryCard extends StatelessWidget {
  const NectarExploreCategoryCard({
    super.key,
    required this.title,
    required this.backgroundColor,
    required this.borderColor,
    required this.imagePath,
    this.artworkKey,
    required this.onTap,
  });

  final String title;
  final Color backgroundColor;
  final Color borderColor;
  final String imagePath;
  final String? artworkKey;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GroceryProductArtwork(
              imageString: imagePath,
              artworkKey: artworkKey,
              width: 104,
              height: 82,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: NectarColors.darkInk,
                height: 1.3,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NectarProductCard extends StatelessWidget {
  const NectarProductCard({
    super.key,
    required this.product,
    required this.onTapAddCart,
    required this.onTapWishlist,
    this.onTapCard,
  });

  final CustomProductCardModel product;
  final VoidCallback onTapAddCart;
  final VoidCallback onTapWishlist;
  final VoidCallback? onTapCard;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 173.3,
        height: 248.5,
        padding: const EdgeInsets.fromLTRB(15, 14, 15, 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: NectarColors.cardBorder, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: GroceryProductArtwork(
                      imageString: product.imageString,
                      artworkKey: product.artworkKey,
                      width: 100,
                      height: 82,
                    ),
                  ),
                ),
                Positioned(
                  top: -6,
                  right: -8,
                  child: IconButton(
                    onPressed: onTapWishlist,
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(4),
                    icon: Icon(
                      product.isWishlisted
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 18,
                      color: product.isWishlisted
                          ? NectarColors.carrotOrange
                          : NectarColors.mutedGray,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              product.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: NectarColors.darkInk,
                letterSpacing: 0.1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              product.formattedSubtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: NectarColors.mutedGray,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.formattedPrice,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: NectarColors.darkInk,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: onTapAddCart,
                  borderRadius: BorderRadius.circular(17),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 45.67,
                    height: 45.67,
                    decoration: BoxDecoration(
                      color: product.isAddedToCart
                          ? NectarColors.darkInk
                          : NectarColors.primaryGreen,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Icon(
                      product.isAddedToCart
                          ? Icons.check_rounded
                          : Icons.add_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
