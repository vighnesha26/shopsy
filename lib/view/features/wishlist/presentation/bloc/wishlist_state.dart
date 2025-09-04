import 'package:equatable/equatable.dart';

import '../../../dashboard/data/models/custom_product_card_model.dart';

class WishListState extends Equatable {
  List<CustomProductCardModel> customProductCardList;
  WishListState({this.customProductCardList = const []});

  WishListState copyWith(
      {List<CustomProductCardModel>? customProductCardList}) {
    return WishListState(
        customProductCardList:
            customProductCardList ?? this.customProductCardList);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [];
}
