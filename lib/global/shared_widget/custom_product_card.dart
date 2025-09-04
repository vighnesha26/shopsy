import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/colors.dart';

class CustomProductCard extends StatelessWidget {
  final String title;
  final int price;
  final String imageString;
  final int weight;
  final bool isWishlisted;
  Function() onTapCart;
  Function() onTapWishList;

  final bool isAddedToCart;

  CustomProductCard(
      {required this.title,
      required this.price,
      required this.imageString,
      required this.weight,
      this.isWishlisted = false,
      this.isAddedToCart = false,
      required this.onTapCart,
      required this.onTapWishList});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: SizedBox(
              width: double.infinity,
              height: 150,
              child: Image.asset(
                imageString,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: CustomColors.rgba9355251,
                      fontWeight: FontWeight.w900)),
              IconButton(
                onPressed: onTapWishList,
                icon: isWishlisted
                    ? Icon(Icons.favorite, size: 20)
                    : Icon(Icons.favorite_border, size: 20),
                tooltip: 'Add to Wishlist',
              ),
            ],
          ),
          Row(
            // spacing: 5,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon(
              //   Icons.currency_rupee,
              //   color: CustomColors.rgba9355251,size: 15,
              // ),
              // DropdownButton(items: [], onChanged: (value){}),
              Text(' ${price} Rs. for per ${weight} Kg',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: CustomColors.rgba9355251,
                      fontWeight: FontWeight.w700)),
              IconButton(
                onPressed: onTapCart,
                icon: isAddedToCart
                    ? Icon(Icons.shopping_cart, size: 20)
                    : Icon(Icons.shopping_cart_outlined, size: 20),
                tooltip: 'Add to Cart',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
