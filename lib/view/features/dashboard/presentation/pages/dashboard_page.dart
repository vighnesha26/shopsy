import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

import '../../../../../global/shared_widget/scaffold_wrapper.dart';
import '../../../../../global/utils/custom_colors.dart';
import '../../../../../global/utils/test_style.dart';
import '../widgets/product_card.dart';
import '../widgets/slider.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});


  @override
  Widget build(BuildContext context) {
    // padding: EdgeInsets.only(left: 20, right: 20, top: 10),
    return SingleChildScrollView(
      child: Column(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Hello Vighnesha , ',
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      color: CustomColors.rgba2020201,
                      fontWeight: FontWeight.w900)),
            ],
          ),
          SizedBox(width: double.infinity, height: 400, child: CustomSlider()),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // shrink to fit content
      
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 2,
                  color: CustomColors.rgba9355251,
                ),
              ),
              Text(
                'Explore Our Products',
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  color: CustomColors.rgba9355251,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 2,
                  color: CustomColors.rgba9355251,
                ),
              ),
            ],
          )
      ,
          Center(
            child: ProductCard(),
          )
        ],
      ),
    );
  }
}
