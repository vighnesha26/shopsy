import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../global/shared_widget/custom_product_card.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';

class ProductCard extends StatelessWidget {
  ProductCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardBloc, DashboardState>(
        builder: (context, DashboardState state) {
          return Wrap(
            children: [
              ...state.customProductCardList.asMap().entries.map((entry) {
                final index = entry.key;
                final e = entry.value;
                return CustomProductCard(
                  isAddedToCart: e.isAddedToCart,
                  isWishlisted: e.isWishlisted,
                  title: e.title,
                  price: e.price,
                  imageString: e.imageString,
                  weight: e.weight,
                  onTapCart: () {
                    context
                        .read<DashboardBloc>()
                        .add(DashboardAddToCartEvent(index: index));


                  },
                  onTapWishList: () {
                    context
                        .read<DashboardBloc>()
                        .add(DashboardAddToWishlistEvent(index: index));
                  },
                );
              })
            ],
          );
        },
        listener: (context, state) {});
  }
}
