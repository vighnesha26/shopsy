import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/shared_preferences/shared_preference.dart';
import '../../../dashboard/data/models/custom_product_card_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState()) {
    on<CartAddEvent>(onCartAddEvent);
    on<IncrementQuantity>(onIncrementQuantity);
    on<DecrementQuantity>(onDecrementQuantity);
    on<RemoveFromCart>(onRemoveFromCart);
  }

  Future<void> onCartAddEvent(
    CartAddEvent event,
    Emitter<CartState> emit,
  ) async {
    final List<String> jsonList = await UserPreferences.getAddToCart();
    final List<CustomProductCardModel> items = jsonList
        .map((jsonStr) =>
            CustomProductCardModel.fromJson(jsonDecode(jsonStr)))
        .toList();
    emit(state.copyWith(customProductCardList: items));
  }

  Future<void> onIncrementQuantity(
    IncrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    final product = updatedList[event.index];
    updatedList[event.index] = product.copyWith(
      quantity: product.quantity + 1,
      isAddedToCart: true,
    );

    await _persistAndEmit(updatedList, emit);
  }

  Future<void> onDecrementQuantity(
    DecrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    final product = updatedList[event.index];
    if (product.quantity > 1) {
      updatedList[event.index] = product.copyWith(
        quantity: product.quantity - 1,
        isAddedToCart: true,
      );
    }

    await _persistAndEmit(updatedList, emit);
  }

  Future<void> onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    updatedList.removeAt(event.index);
    await _persistAndEmit(updatedList, emit);
  }

  Future<void> _persistAndEmit(
    List<CustomProductCardModel> updatedList,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(customProductCardList: updatedList));
    final List<String> jsonListWishList = updatedList
        .where((p) => p.isWishlisted)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToWishList(jsonListWishList);
    final List<String> jsonList = updatedList
        .where((p) => p.isAddedToCart)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToCart(jsonList);
  }
}
