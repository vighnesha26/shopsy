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

  onCartAddEvent(CartAddEvent event, Emitter<CartState> emit) async {
    final List<String> jsonList = await UserPreferences.getAddToCart();
    List<CustomProductCardModel> j1 = jsonList
        .map((jsonStr) => CustomProductCardModel.fromJson(
            jsonDecode(jsonStr))) // your fromJson
        .toList();
    emit(state.copyWith(customProductCardList: j1));
  }

  onIncrementQuantity(IncrementQuantity event, Emitter<CartState> emit) {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    final product = updatedList[event.index];
    updatedList[event.index] = CustomProductCardModel(
        title: product.title,
        price: product.price,
        imageString: product.imageString,
        weight: product.weight,
        quantity: product.quantity + 1,
        isWishlisted: product.isWishlisted,
        isAddedToCart: !product.isAddedToCart);

    emit(state.copyWith(customProductCardList: updatedList));
  }

  onDecrementQuantity(DecrementQuantity event, Emitter<CartState> emit) {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    final product = updatedList[event.index];

    if (product.quantity > 1) {
      updatedList[event.index] = CustomProductCardModel(
          title: product.title,
          price: product.price,
          imageString: product.imageString,
          weight: product.weight,
          quantity: product.quantity - 1,
          isWishlisted: product.isWishlisted,
          isAddedToCart: !product.isAddedToCart);
    }

    emit(state.copyWith(customProductCardList: updatedList));
  }

  onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);

    updatedList.removeAt(event.index);
    emit(state.copyWith(customProductCardList: updatedList));
  }
}
