import 'package:flutter/material.dart';

import '../utils/custom_colors.dart';


class GetCustomColors {

  static Color getColoursForChartAsPerScore (int count){
      late Color color;
    if(count >= 90){
      color = CustomColors.rgba0178901;
    }else if(count <= 89  && count >= 70 ) {
      color = CustomColors.rgba0178901;
    }else if(count <= 69  && count >= 50 ) {
      color = CustomColors.rgba0178901;
    }else{
      color = CustomColors.rgba255001;
      }

    return color;
  }

}