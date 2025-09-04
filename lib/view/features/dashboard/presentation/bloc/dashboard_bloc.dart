import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../../core/shared_preferences/shared_preference.dart';
import '../../../../../global/utils/assets_path.dart';
import '../../../../../global/utils/constant_strings.dart';
import '../../data/models/custom_product_card_model.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardState()) {
    List<CustomProductCardModel> staticProductList = [
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
      CustomProductCardModel(
          title: ConstantStrings.indrayaniRice,
          price: ConstantStrings.indrayaniRicePricePerKg,
          imageString: AssetsPath.indrayaniSmall,
          weight: ConstantStrings.indrayaniRiceKg),
    ];
    UserPreferences.clearStorage();
    emit(state.copyWith(customProductCardList: staticProductList));
    on<DashboardAddToWishlistEvent>(addToWishList);
    on<DashboardAddToCartEvent>(addToCart);
  }

  addToCart(DashboardAddToCartEvent event, Emitter<DashboardState> emit) async {
    if (state.customProductCardList.isEmpty) {
      emit(state.copyWith(errMsg: "⚠️ No products loaded yet!"));
    }

    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);
    final product = updatedList[event.index!];
    updatedList[event.index!] = CustomProductCardModel(
        title: product.title,
        price: product.price,
        imageString: product.imageString,
        weight: product.weight,
        isAddedToCart: !product.isAddedToCart,
        isWishlisted: product.isWishlisted);
    emit(state.copyWith(customProductCardList: updatedList));
    final List<String> jsonList = updatedList
        .where((p) => p.isAddedToCart)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToCart(jsonList);
  }

  addToWishList(
      DashboardAddToWishlistEvent event, Emitter<DashboardState> emit) async {
    if (state.customProductCardList.isEmpty) {
      emit(state.copyWith(errMsg: "⚠️ No products loaded yet!"));
    }

    final updatedList =
        List<CustomProductCardModel>.from(state.customProductCardList);
    final product = updatedList[event.index!];
    updatedList[event.index!] = CustomProductCardModel(
        title: product.title,
        price: product.price,
        imageString: product.imageString,
        weight: product.weight,
        isWishlisted: !product.isWishlisted,
        isAddedToCart: product.isAddedToCart);
    emit(state.copyWith(customProductCardList: updatedList));

    final List<String> jsonList = updatedList
        .where((p) => p.isWishlisted)
        .map((p) => jsonEncode(p.toJson()))
        .toList();
    await UserPreferences.setAddToWishList(jsonList);
  }
}
