import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/shared_preferences/shared_preference.dart';
import '../../../../../global/utils/assets_path.dart';
import '../../data/models/custom_product_card_model.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc()
      : super(DashboardState(customProductCardList: _initialProducts)) {
    UserPreferences.clearStorage();
    on<DashboardAddToWishlistEvent>(addToWishList);
    on<DashboardAddToCartEvent>(addToCart);
    on<DashboardSetCartQuantityEvent>(setCartQuantity);
  }

  static final List<CustomProductCardModel> _initialProducts = [
    // Exclusive Offer
    CustomProductCardModel(
      title: 'Organic Bananas',
      subtitle: '7pcs, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'exclusive',
      category: 'fruits_veg',
      description:
          'Bananas are naturally sweet, potassium-rich, and a convenient source of daily energy.',
      artworkKey: 'bananas',
    ),
    CustomProductCardModel(
      title: 'Red Apple',
      subtitle: '1kg, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'exclusive',
      category: 'fruits_veg',
      description:
          'Apples are nutritious. Apples may be good for weight loss. Apples may be good for your heart. As part of a healthful and varied diet.',
      artworkKey: 'apple',
    ),
    CustomProductCardModel(
      title: 'Indrayani Rice',
      subtitle: '1kg, Priceg',
      price: 75,
      displayPrice: '₹75',
      imageString: AssetsPath.indrayaniSmall,
      weight: 1,
      section: 'exclusive',
      category: 'oil_ghee',
      description:
          'Aromatic Indrayani rice harvested from local farms, known for its soft texture and rich flavor.',
    ),

    // Best Selling
    CustomProductCardModel(
      title: 'Bell Pepper Red',
      subtitle: '1kg, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'best_selling',
      category: 'fruits_veg',
      description:
          'Crisp, sweet red bell peppers packed with Vitamin C and antioxidants for salads and stir-fries.',
      artworkKey: 'pepper',
    ),
    CustomProductCardModel(
      title: 'Ginger',
      subtitle: '250gm, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'best_selling',
      category: 'fruits_veg',
      description:
          'Fresh aromatic ginger root ideal for teas, curries, and soothing home remedies.',
      artworkKey: 'ginger',
    ),
    CustomProductCardModel(
      title: 'Ambemohar Rice',
      subtitle: '1kg, Priceg',
      price: 90,
      displayPrice: '₹90',
      imageString: AssetsPath.ambemohar,
      weight: 1,
      section: 'best_selling',
      category: 'oil_ghee',
      description:
          'Traditional short-grain fragrant Ambemohar rice, prized for soft khichdi and festive dishes.',
    ),

    // Groceries
    CustomProductCardModel(
      title: 'Beef Bone',
      subtitle: '1kg, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'groceries',
      category: 'meat_fish',
      description:
          'Freshly cut beef bone ideal for slow-simmered broths, stews, and hearty soups.',
      artworkKey: 'beef',
    ),
    CustomProductCardModel(
      title: 'Broiler Chicken',
      subtitle: '1kg, Priceg',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'groceries',
      category: 'meat_fish',
      description:
          'Tender, cleaned broiler chicken cuts ready for grilling, roasting, or curries.',
      artworkKey: 'chicken',
    ),
    CustomProductCardModel(
      title: 'Kolam Rice',
      subtitle: '1kg, Priceg',
      price: 68,
      displayPrice: '₹68',
      imageString: AssetsPath.kolam,
      weight: 1,
      section: 'groceries',
      category: 'oil_ghee',
      description:
          'Light, fluffy daily-use Kolam rice grains that cook evenly and digest easily.',
    ),

    // Explore & Search items (Dairy & Eggs, Bakery, Oil & Ghee, Beverages)
    CustomProductCardModel(
      title: 'Egg Chicken Red',
      subtitle: '4pcs, Price',
      price: 2,
      displayPrice: '\$1.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'explore',
      category: 'dairy_eggs',
      description:
          'Farm-fresh brown chicken eggs rich in protein and essential vitamins.',
      artworkKey: 'eggs_red',
    ),
    CustomProductCardModel(
      title: 'Egg Chicken White',
      subtitle: '180g, Price',
      price: 2,
      displayPrice: '\$1.50',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'explore',
      category: 'dairy_eggs',
      description:
          'Clean white shell eggs sourced daily for baking, breakfast, and high-protein meals.',
      artworkKey: 'eggs_white',
    ),
    CustomProductCardModel(
      title: 'Egg Pasta',
      subtitle: '30gm, Price',
      price: 16,
      displayPrice: '\$15.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'explore',
      category: 'bakery_snacks',
      description:
          'Artisanal golden egg pasta crafted for al dente texture and rich sauce absorption.',
      artworkKey: 'bakery',
    ),
    CustomProductCardModel(
      title: 'Egg Noodles',
      subtitle: '2L, Price',
      price: 16,
      displayPrice: '\$15.99',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'explore',
      category: 'bakery_snacks',
      description:
          'Quick-cooking egg noodles that stay springy in stir-fries and broths.',
      artworkKey: 'noodles',
    ),
    CustomProductCardModel(
      title: 'Mayonnais Eggless',
      subtitle: '325ml, Price',
      price: 5,
      displayPrice: '\$4.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'explore',
      category: 'oil_ghee',
      description:
          'Creamy eggless mayonnaise perfect for sandwiches, wraps, and dips.',
      artworkKey: 'mayo',
    ),
    CustomProductCardModel(
      title: 'Pure Cooking Oil',
      subtitle: '1L, Price',
      price: 7,
      displayPrice: '\$6.99',
      imageString: AssetsPath.field3,
      weight: 1,
      section: 'explore',
      category: 'oil_ghee',
      description:
          'Light, heart-friendly refined cooking oil suitable for everyday frying and sauteing.',
      artworkKey: 'oil_ghee',
    ),
    CustomProductCardModel(
      title: 'Sparkling Water',
      subtitle: '330ml, Price',
      price: 2,
      displayPrice: '\$1.99',
      imageString: AssetsPath.field2,
      weight: 1,
      section: 'explore',
      category: 'beverages',
      description:
          'Crisp sparkling mineral beverage served chilled for instant refreshment.',
      artworkKey: 'beverages',
    ),
  ];

  Future<void> addToCart(
    DashboardAddToCartEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.customProductCardList.isEmpty || event.index == null) {
      emit(state.copyWith(errMsg: '⚠️ No products loaded yet!'));
      return;
    }

    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);
    final product = updatedList[event.index!];
    updatedList[event.index!] = product.copyWith(
      isAddedToCart: !product.isAddedToCart,
    );
    await _persistCart(updatedList, emit);
  }

  Future<void> setCartQuantity(
    DashboardSetCartQuantityEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (event.index < 0 || event.index >= state.customProductCardList.length) {
      return;
    }

    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);
    final product = updatedList[event.index];
    updatedList[event.index] = product.copyWith(
      quantity: event.quantity < 1 ? 1 : event.quantity,
      isAddedToCart: true,
    );
    await _persistCart(updatedList, emit);
  }

  Future<void> _persistCart(
    List<CustomProductCardModel> updatedList,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(customProductCardList: updatedList));

    final List<String> jsonList = updatedList
        .where((p) => p.isAddedToCart)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToCart(jsonList);
  }

  Future<void> addToWishList(
    DashboardAddToWishlistEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.customProductCardList.isEmpty || event.index == null) {
      emit(state.copyWith(errMsg: '⚠️ No products loaded yet!'));
      return;
    }

    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);
    final product = updatedList[event.index!];
    updatedList[event.index!] = product.copyWith(
      isWishlisted: !product.isWishlisted,
    );
    emit(state.copyWith(customProductCardList: updatedList));

    final List<String> jsonList = updatedList
        .where((p) => p.isWishlisted)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToWishList(jsonList);
  }
}
