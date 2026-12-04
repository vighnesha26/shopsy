import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/routes/app_route.gr.dart';
import '../../../../../global/shared_widget/grocery_product_artwork.dart';
import '../../../../../global/shared_widget/nectar_brand_widgets.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../../../global/utils/assets_path.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../../data/models/custom_product_card_model.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/nectar_home_widgets.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _shopSearchController = TextEditingController();
  final TextEditingController _exploreSearchController = TextEditingController();
  int _selectedTabIndex = 0;
  String _shopSearchQuery = '';
  String _exploreSearchQuery = '';
  String? _selectedExploreCategory;
  Set<String> _filterCategories = {};
  String _selectedLocation = 'Dhaka, Banassre';

  static const List<String> _locations = [
    'Dhaka, Banassre',
    'Mumbai, Bandra',
    'Pune, Kothrud',
  ];

  static const List<_ExploreCategoryConfig> _exploreCategories = [
    _ExploreCategoryConfig(
      id: 'fruits_veg',
      title: 'Fresh Fruits\n& Vegetable',
      bgColor: Color(0x1A53B175),
      borderColor: Color(0xB353B175),
      artworkKey: 'bananas',
    ),
    _ExploreCategoryConfig(
      id: 'oil_ghee',
      title: 'Cooking Oil\n& Ghee',
      bgColor: Color(0x1AF8A44C),
      borderColor: Color(0xB3F8A44C),
      artworkKey: 'oil_ghee',
    ),
    _ExploreCategoryConfig(
      id: 'meat_fish',
      title: 'Meat & Fish',
      bgColor: Color(0x40F7A593),
      borderColor: Color(0xFFF7A593),
      artworkKey: 'beef',
    ),
    _ExploreCategoryConfig(
      id: 'bakery_snacks',
      title: 'Bakery & Snacks',
      bgColor: Color(0x40D3B0E0),
      borderColor: Color(0xFFD3B0E0),
      artworkKey: 'bakery',
    ),
    _ExploreCategoryConfig(
      id: 'dairy_eggs',
      title: 'Dairy & Eggs',
      bgColor: Color(0x40FDE598),
      borderColor: Color(0xFFFDE598),
      artworkKey: 'eggs_red',
    ),
    _ExploreCategoryConfig(
      id: 'beverages',
      title: 'Beverages',
      bgColor: Color(0x40B7DFF5),
      borderColor: Color(0xFFB7DFF5),
      artworkKey: 'beverages',
    ),
  ];

  @override
  void dispose() {
    _shopSearchController.dispose();
    _exploreSearchController.dispose();
    super.dispose();
  }

  void _onSelectTab(int index) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    if (index == 2) {
      context.read<CartBloc>().add(CartAddEvent());
    }
    setState(() => _selectedTabIndex = index);
  }

  void _openProductDetail(int productIndex) {
    context.router.push(ProductDetailRoute(productIndex: productIndex));
  }

  void _showLocationPicker() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Delivery Location',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: NectarColors.darkInk,
                  ),
                ),
                const SizedBox(height: 12),
                ..._locations.map(
                  (loc) => ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: loc == _selectedLocation
                          ? NectarColors.primaryGreen
                          : NectarColors.locationGray,
                    ),
                    title: Text(
                      loc,
                      style: TextStyle(
                        fontWeight: loc == _selectedLocation
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    trailing: loc == _selectedLocation
                        ? const Icon(
                            Icons.check_circle,
                            color: NectarColors.primaryGreen,
                          )
                        : null,
                    onTap: () {
                      setState(() => _selectedLocation = loc);
                      Navigator.of(sheetContext).pop();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openExploreFilterSheet() {
    final tempSelected = Set<String>.from(_filterCategories);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              decoration: const BoxDecoration(
                color: NectarColors.searchFill,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: const EdgeInsets.fromLTRB(25, 22, 25, 26),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Filters',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: NectarColors.darkInk,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          icon: const Icon(Icons.close_rounded,
                              color: NectarColors.darkInk),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: NectarColors.darkInk,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._exploreCategories.map((cat) {
                      final checked = tempSelected.contains(cat.id);
                      return CheckboxListTile(
                        value: checked,
                        activeColor: NectarColors.primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        title: Text(
                          cat.title.replaceAll('\n', ' '),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: checked
                                ? NectarColors.primaryGreen
                                : NectarColors.darkInk,
                          ),
                        ),
                        onChanged: (val) {
                          setSheetState(() {
                            if (val == true) {
                              tempSelected.add(cat.id);
                            } else {
                              tempSelected.remove(cat.id);
                            }
                          });
                        },
                      );
                    }),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 67,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _filterCategories = tempSelected;
                            _selectedExploreCategory = null;
                          });
                          Navigator.of(sheetContext).pop();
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
                          'Apply Filter',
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
              ),
            );
          },
        );
      },
    );
  }

  void _toggleCartAndNotify(int productIndex, CustomProductCardModel product) {
    context
        .read<DashboardBloc>()
        .add(DashboardAddToCartEvent(index: productIndex));
    context.read<CartBloc>().add(CartAddEvent());
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(milliseconds: 1200),
          backgroundColor: NectarColors.darkInk,
          content: Text(
            product.isAddedToCart
                ? '${product.title} removed from cart'
                : '${product.title} added to cart',
          ),
        ),
      );
  }

  void _addAllFavouritesToCart(
    List<MapEntry<int, CustomProductCardModel>> wishlisted,
  ) {
    final bloc = context.read<DashboardBloc>();
    for (final entry in wishlisted) {
      bloc.add(
        DashboardSetCartQuantityEvent(
          index: entry.key,
          quantity: entry.value.quantity > 0 ? entry.value.quantity : 1,
        ),
      );
    }
    context.read<CartBloc>().add(CartAddEvent());
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(milliseconds: 1400),
          backgroundColor: NectarColors.primaryGreen,
          content: Text(
            'Added ${wishlisted.length} favourite item(s) to cart',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NectarColors.surfaceWhite,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            return switch (_selectedTabIndex) {
              0 => _buildShopTab(state.customProductCardList),
              1 => _buildExploreTab(state.customProductCardList),
              2 => const CartPage(),
              3 => _buildFavouriteTab(state.customProductCardList),
              _ => _buildAccountTab(),
            };
          },
        ),
      ),
      bottomNavigationBar: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          final cartCount = state.customProductCardList
              .where((item) => item.isAddedToCart)
              .length;
          return _NectarBottomNavBar(
            selectedIndex: _selectedTabIndex,
            cartCount: cartCount,
            onTap: _onSelectTab,
          );
        },
      ),
    );
  }

  Widget _buildShopTab(List<CustomProductCardModel> allProducts) {
    final indexed = allProducts.asMap().entries.toList();
    final filtered = _shopSearchQuery.trim().isEmpty
        ? indexed
        : indexed
            .where((e) => e.value.title
                .toLowerCase()
                .contains(_shopSearchQuery.trim().toLowerCase()))
            .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          const Center(child: NectarCarrotLogo(size: 28)),
          const SizedBox(height: 10),
          Center(
            child: InkWell(
              onTap: _showLocationPicker,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 20,
                      color: NectarColors.locationGray,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _selectedLocation,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: NectarColors.locationGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _NectarSearchBar(
              controller: _shopSearchController,
              query: _shopSearchQuery,
              onChanged: (value) => setState(() => _shopSearchQuery = value),
              onClear: () {
                _shopSearchController.clear();
                setState(() => _shopSearchQuery = '');
              },
            ),
          ),
          const SizedBox(height: 20),
          if (_shopSearchQuery.trim().isNotEmpty)
            _buildProductGridSection('Search Results', filtered)
          else ...[
            const NectarPromoBannerCarousel(),
            const SizedBox(height: 28),
            NectarSectionHeader(
              title: 'Exclusive Offer',
              onSeeAll: () => _onSelectTab(1),
            ),
            const SizedBox(height: 16),
            _buildHorizontalProductList(
              indexed.where((e) => e.value.section == 'exclusive').toList(),
            ),
            const SizedBox(height: 28),
            NectarSectionHeader(
              title: 'Best Selling',
              onSeeAll: () => _onSelectTab(1),
            ),
            const SizedBox(height: 16),
            _buildHorizontalProductList(
              indexed.where((e) => e.value.section == 'best_selling').toList(),
            ),
            const SizedBox(height: 28),
            NectarSectionHeader(
              title: 'Groceries',
              onSeeAll: () => _onSelectTab(1),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 105,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  NectarCategoryPill(
                    title: 'Pulses',
                    tintColor: NectarColors.pulsesTint,
                    imagePath: AssetsPath.field2,
                    artworkKey: 'pulses',
                    width: 248,
                    onTap: () => _onSelectTab(1),
                  ),
                  const SizedBox(width: 15),
                  NectarCategoryPill(
                    title: 'Rice',
                    tintColor: NectarColors.primaryGreen,
                    imagePath: AssetsPath.indrayaniSmall,
                    width: 237,
                    onTap: () => _onSelectTab(1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildHorizontalProductList(
              indexed.where((e) => e.value.section == 'groceries').toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExploreTab(List<CustomProductCardModel> allProducts) {
    final isSearchingOrFiltered = _exploreSearchQuery.trim().isNotEmpty ||
        _selectedExploreCategory != null ||
        _filterCategories.isNotEmpty;

    if (!isSearchingOrFiltered) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(25, 16, 25, 24),
        child: Column(
          children: [
            const Text(
              'Find Products',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: NectarColors.darkInk,
              ),
            ),
            const SizedBox(height: 20),
            _NectarSearchBar(
              controller: _exploreSearchController,
              query: _exploreSearchQuery,
              onChanged: (value) =>
                  setState(() => _exploreSearchQuery = value),
              onClear: () {
                _exploreSearchController.clear();
                setState(() => _exploreSearchQuery = '');
              },
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _exploreCategories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                mainAxisExtent: 189,
              ),
              itemBuilder: (context, i) {
                final cat = _exploreCategories[i];
                return NectarExploreCategoryCard(
                  title: cat.title,
                  backgroundColor: cat.bgColor,
                  borderColor: cat.borderColor,
                  imagePath: AssetsPath.field2,
                  artworkKey: cat.artworkKey,
                  onTap: () {
                    setState(() => _selectedExploreCategory = cat.id);
                  },
                );
              },
            ),
          ],
        ),
      );
    }

    // Search / Category Filtered View matching the Figma Search screen
    final query = _exploreSearchQuery.trim().toLowerCase();
    final filtered = allProducts.asMap().entries.where((entry) {
      final p = entry.value;
      final matchesQuery =
          query.isEmpty || p.title.toLowerCase().contains(query);
      final matchesCategory = _selectedExploreCategory == null ||
          p.category == _selectedExploreCategory;
      final matchesFilter = _filterCategories.isEmpty ||
          _filterCategories.contains(p.category);
      return matchesQuery && matchesCategory && matchesFilter;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  _exploreSearchController.clear();
                  setState(() {
                    _exploreSearchQuery = '';
                    _selectedExploreCategory = null;
                    _filterCategories = {};
                  });
                },
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.only(right: 10, top: 8, bottom: 8),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: NectarColors.darkInk,
                ),
              ),
              Expanded(
                child: _NectarSearchBar(
                  controller: _exploreSearchController,
                  query: _exploreSearchQuery,
                  onChanged: (value) =>
                      setState(() => _exploreSearchQuery = value),
                  onClear: () {
                    _exploreSearchController.clear();
                    setState(() => _exploreSearchQuery = '');
                  },
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _openExploreFilterSheet,
                tooltip: 'Filter',
                icon: Icon(
                  Icons.tune_rounded,
                  color: _filterCategories.isNotEmpty
                      ? NectarColors.primaryGreen
                      : NectarColors.darkInk,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildProductGridSection(
            _selectedExploreCategory != null
                ? _exploreCategories
                    .firstWhere((c) => c.id == _selectedExploreCategory)
                    .title
                    .replaceAll('\n', ' ')
                : 'Search Results',
            filtered,
            horizontalPadding: 0,
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalProductList(
    List<MapEntry<int, CustomProductCardModel>> items,
  ) {
    return SizedBox(
      height: 249,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 15),
        itemBuilder: (context, i) {
          final entry = items[i];
          return NectarProductCard(
            product: entry.value,
            onTapCard: () => _openProductDetail(entry.key),
            onTapAddCart: () => _toggleCartAndNotify(entry.key, entry.value),
            onTapWishlist: () {
              context
                  .read<DashboardBloc>()
                  .add(DashboardAddToWishlistEvent(index: entry.key));
            },
          );
        },
      ),
    );
  }

  Widget _buildProductGridSection(
    String title,
    List<MapEntry<int, CustomProductCardModel>> items, {
    double horizontalPadding = 24,
  }) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: Center(
          child: Text(
            'No matching groceries found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: NectarColors.mutedGray,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: NectarColors.darkInk,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 249,
            ),
            itemBuilder: (context, i) {
              final entry = items[i];
              return NectarProductCard(
                product: entry.value,
                onTapCard: () => _openProductDetail(entry.key),
                onTapAddCart: () =>
                    _toggleCartAndNotify(entry.key, entry.value),
                onTapWishlist: () {
                  context
                      .read<DashboardBloc>()
                      .add(DashboardAddToWishlistEvent(index: entry.key));
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFavouriteTab(List<CustomProductCardModel> allProducts) {
    final wishlisted = allProducts
        .asMap()
        .entries
        .where((e) => e.value.isWishlisted)
        .toList();

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 16, bottom: 18),
          child: Text(
            'Favourite',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: NectarColors.darkInk,
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: NectarColors.cardBorder),
        if (wishlisted.isEmpty)
          const Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border_rounded,
                    size: 64,
                    color: NectarColors.mutedGray,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No favourites yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: NectarColors.darkInk,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tap the heart icon on any grocery item',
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
              itemCount: wishlisted.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 1,
                color: NectarColors.cardBorder,
              ),
              itemBuilder: (context, i) {
                final entry = wishlisted[i];
                final item = entry.value;
                return InkWell(
                  onTap: () => _openProductDetail(entry.key),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: Row(
                      children: [
                        GroceryProductArtwork(
                          imageString: item.imageString,
                          artworkKey: item.artworkKey,
                          width: 54,
                          height: 54,
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: NectarColors.darkInk,
                                ),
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
                            ],
                          ),
                        ),
                        Text(
                          item.formattedPrice,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: NectarColors.darkInk,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: NectarColors.darkInk,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1, thickness: 1, color: NectarColors.cardBorder),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 14, 25, 16),
            child: SizedBox(
              width: double.infinity,
              height: 67,
              child: ElevatedButton(
                onPressed: () => _addAllFavouritesToCart(wishlisted),
                style: ElevatedButton.styleFrom(
                  backgroundColor: NectarColors.primaryGreen,
                  foregroundColor: NectarColors.backgroundLight,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(19),
                  ),
                ),
                child: const Text(
                  'Add All To Cart',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: NectarColors.backgroundLight,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildAccountTab() {
    const menuItems = [
      (Icons.shopping_bag_outlined, 'Orders'),
      (Icons.badge_outlined, 'My Details'),
      (Icons.location_on_outlined, 'Delivery Address'),
      (Icons.credit_card_outlined, 'Payment Methods'),
      (Icons.local_offer_outlined, 'Promo Code'),
      (Icons.notifications_none_rounded, 'Notifications'),
      (Icons.help_outline_rounded, 'Help'),
      (Icons.info_outline_rounded, 'About'),
    ];

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 22, 25, 24),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(27),
                        child: Container(
                          width: 64,
                          height: 64,
                          color:
                              NectarColors.primaryGreen.withValues(alpha: 0.16),
                          child: const Icon(
                            Icons.person_rounded,
                            size: 36,
                            color: NectarColors.primaryGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Flexible(
                                  child: Text(
                                    'Afsar Hossen',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: NectarColors.darkInk,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                InkWell(
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        const SnackBar(
                                          duration:
                                              Duration(milliseconds: 1200),
                                          content: Text('Edit profile details'),
                                        ),
                                      );
                                  },
                                  child: const Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                    color: NectarColors.primaryGreen,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Imshuvo97@gmail.com',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: NectarColors.mutedGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: NectarColors.cardBorder,
                ),
                ...menuItems.map(
                  (item) => Column(
                    children: [
                      InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                duration: const Duration(milliseconds: 1000),
                                content: Text('Opened ${item.$2}'),
                              ),
                            );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 18,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                item.$1,
                                size: 22,
                                color: NectarColors.darkInk,
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Text(
                                  item.$2,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: NectarColors.darkInk,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                size: 22,
                                color: NectarColors.darkInk,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: NectarColors.cardBorder,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(25, 16, 25, 18),
          child: SizedBox(
            width: double.infinity,
            height: 67,
            child: ElevatedButton(
              onPressed: () {
                context.router.replaceAll([const OnboardingRoute()]);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: NectarColors.searchFill,
                foregroundColor: NectarColors.primaryGreen,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(19),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24),
              ),
              child: const Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Icon(
                      Icons.logout_rounded,
                      color: NectarColors.primaryGreen,
                      size: 22,
                    ),
                  ),
                  Text(
                    'Log Out',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: NectarColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NectarSearchBar extends StatelessWidget {
  const _NectarSearchBar({
    required this.controller,
    required this.query,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String query;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: NectarColors.searchFill,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: NectarColors.darkInk,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF181B19),
            size: 22,
          ),
          suffixIcon: query.isNotEmpty
              ? IconButton(
                  onPressed: onClear,
                  icon: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFFC5C5C5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                )
              : null,
          hintText: 'Search Store',
          hintStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: NectarColors.mutedGray,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}

class _ExploreCategoryConfig {
  const _ExploreCategoryConfig({
    required this.id,
    required this.title,
    required this.bgColor,
    required this.borderColor,
    required this.artworkKey,
  });

  final String id;
  final String title;
  final Color bgColor;
  final Color borderColor;
  final String artworkKey;
}

class _NectarBottomNavBar extends StatelessWidget {
  const _NectarBottomNavBar({
    required this.selectedIndex,
    required this.cartCount,
    required this.onTap,
  });

  final int selectedIndex;
  final int cartCount;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Container(
      height: 76 + bottomPadding,
      padding: EdgeInsets.only(bottom: bottomPadding, top: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF555E58).withValues(alpha: 0.09),
            offset: const Offset(2, -5),
            blurRadius: 15,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavItem(
              icon: Icons.storefront_rounded,
              label: 'Shop',
              isSelected: selectedIndex == 0,
              onTap: () => onTap(0),
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.manage_search_rounded,
              label: 'Explore',
              isSelected: selectedIndex == 1,
              onTap: () => onTap(1),
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.shopping_cart_outlined,
              label: 'Cart',
              badgeCount: cartCount,
              isSelected: selectedIndex == 2,
              onTap: () => onTap(2),
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.favorite_border_rounded,
              label: 'Favourite',
              isSelected: selectedIndex == 3,
              onTap: () => onTap(3),
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.person_outline_rounded,
              label: 'Account',
              isSelected: selectedIndex == 4,
              onTap: () => onTap(4),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final color =
        isSelected ? NectarColors.primaryGreen : NectarColors.darkInk;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: 24),
                if (badgeCount > 0)
                  Positioned(
                    right: -8,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: NectarColors.primaryGreen,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$badgeCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
