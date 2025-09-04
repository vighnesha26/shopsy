import 'package:equatable/equatable.dart';

import '../../data/models/custom_product_card_model.dart';


class DashboardState extends Equatable {
  String? errMsg;
  bool? addToCart;
  bool addToWishList;
  List<CustomProductCardModel> customProductCardList;

  DashboardState(
      {this.errMsg,
      this.addToWishList = false,
      this.addToCart,
      this.customProductCardList=const []});

  DashboardState copyWith(
      {dashboardStateEnum,
      String? errMsg,
      bool? addToCart,
      bool? addToWishList,
      List<CustomProductCardModel>? customProductCardList}) {
    return DashboardState(
        errMsg: errMsg ?? this.errMsg,
        addToCart: addToCart ?? this.addToCart,
        addToWishList: addToWishList ?? this.addToWishList,
        customProductCardList:
            customProductCardList ?? this.customProductCardList);
  }

  @override
  // TODO: implement props
  List<Object?> get props =>
      [errMsg, addToCart, addToWishList, customProductCardList];
}
