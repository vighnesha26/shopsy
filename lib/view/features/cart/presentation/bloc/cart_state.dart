import 'package:equatable/equatable.dart';

import '../../../dashboard/data/models/custom_product_card_model.dart';

class CartState extends Equatable {
  List<CustomProductCardModel> customProductCardList;
  CartState({this.customProductCardList = const []});

  CartState copyWith(
      {List<CustomProductCardModel>? customProductCardList}) {
    return CartState(
        customProductCardList:
        customProductCardList ?? this.customProductCardList);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [customProductCardList];
}
