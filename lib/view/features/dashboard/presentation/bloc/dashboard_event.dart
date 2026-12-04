import '../../data/models/custom_product_card_model.dart';

abstract class DashboardEvent {}

class DashboardAddToWishlistEvent extends DashboardEvent {
  final bool? addToWishList;
  final List<CustomProductCardModel>? addToWishListProduct;
  final int? index;

  DashboardAddToWishlistEvent({
    this.addToWishList,
    this.addToWishListProduct,
    this.index,
  });
}

class DashboardAddToCartEvent extends DashboardEvent {
  final bool? addToCart;
  final int? index;
  final List<CustomProductCardModel>? addToCartProduct;

  DashboardAddToCartEvent({
    this.addToCart,
    this.addToCartProduct,
    this.index,
  });
}

class DashboardSetCartQuantityEvent extends DashboardEvent {
  final int index;
  final int quantity;

  DashboardSetCartQuantityEvent({
    required this.index,
    required this.quantity,
  });
}
