import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../utils/custom_colors.dart';
import '../utils/test_style.dart';

Widget customLoginText({required title, required subTitle,required context}) {

  return Container(
    // width: double.infinity,
    // height: double.infinity,
    color: CustomColors.rgba3030461,
    child: Padding(
      padding: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: CustomColors.rgba2020201,fontWeight: FontWeight.w900)
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            subTitle,
            textAlign: TextAlign.center,
            style:Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: CustomColors.rgba2020201,fontWeight: FontWeight.w700)
            ),

        ],
      ),
    ),
  );
}
