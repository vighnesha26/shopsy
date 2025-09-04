import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/routes/app_route.gr.dart';
import '../../view/features/cart/presentation/bloc/cart_bloc.dart';
import '../../view/features/cart/presentation/bloc/cart_event.dart';
import '../theme/colors.dart';
import '../utils/assets_path.dart';

PreferredSizeWidget customAppBar({required BuildContext context}) {
  return AppBar(
    toolbarHeight: 60,
    backgroundColor: Theme.of(context).cardColor,
    title: Row(
      spacing: 10,
      children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child:

          Row(
            children: [
              SizedBox(
                  height:30,
                  width: 30,
                  child: Image.asset(AssetsPath.logo1)),
              Text(
                  "Shopsy ",
                  style:Theme.of(context).textTheme.headlineSmall!.copyWith(

                      fontWeight: FontWeight.w900)
              ),
            ],
          ),

        ),
      ],
    ),
    actions: [
      // IconButton(
      //   // autofocus: true,
      //   icon: const Icon(
      //     Icons.notifications_none_outlined,
      //   ),
      //   onPressed: () {
      //     // Handle search action
      //   },
      // ),
      Padding(
        padding: const EdgeInsets.all(3),
        child: IconButton(
          autofocus: true,
          icon: const Icon(
            Icons.person,
          ),
          onPressed: () {},
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(3),
        child: IconButton(
          autofocus: true,
          icon: Icon(
            Icons.shopping_cart_outlined,color: CustomColors.rgba0001,
          ),
          onPressed: () {
            context.router.push(CartRoute() );
            context.read<CartBloc>().add(CartAddEvent());

          },
        ),
      ),
    ],
    centerTitle: false,
    elevation: 0,
  );
}
