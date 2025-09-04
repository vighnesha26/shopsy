
import 'package:flutter/material.dart';

import 'custom_colors.dart';





class MyCustomTextStyle {

  static TextStyle bold500BlackTextStyle(
      {required double fontSize, FontStyle? style, Color? color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color ?? CustomColors.rgba0001,
        fontWeight: FontWeight.w500,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,

        decoration: TextDecoration.none);
  }

  static TextStyle bold400BlackTextStyle(
      {required double fontSize, FontStyle? style, Color? color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color ?? CustomColors.rgba0001,
        fontWeight: FontWeight.w400,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,
        decoration: TextDecoration.none);
  }


  static TextStyle bold500BlueTextStyle(
      {required double fontSize, FontStyle? style}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: CustomColors.rgba15602011,
        fontWeight: FontWeight.w500,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,
        decoration: TextDecoration.none);
  }

  static TextStyle bold700BlackTextStyle(
      {required double fontSize, FontStyle? style, Color? color}) {
    return TextStyle(
      overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color ?? CustomColors.rgba0001,
        fontWeight: FontWeight.w700,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,
        decoration: TextDecoration.none);
  }
  static TextStyle bold300TextStyle(
      {required double fontSize, FontStyle? style, required Color color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w300,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,
        decoration: TextDecoration.none);
  }
  static TextStyle inputTextStyle(
      {required double fontSize, Color? color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color ?? CustomColors.rgba0001,
        fontWeight: FontWeight.normal,
        fontFamily: 'JioType',
        fontStyle: FontStyle.normal,
        decoration: TextDecoration.none);
  }
  static TextStyle inputHintTextStyle(
      {required double fontSize, Color? color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color ?? CustomColors.rgba0001,
        fontWeight: FontWeight.normal,
        fontFamily: 'JioType',
        fontStyle: FontStyle.normal,
        decoration: TextDecoration.none);
  }

  static TextStyle bold300TextStyle1(
      {required double fontSize, FontStyle? style, required Color color}) {
    return TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        color: color,
        height: 1,
        fontWeight: FontWeight.w300,
        fontFamily: 'JioType',
        fontStyle: style ?? FontStyle.normal ,
        decoration: TextDecoration.none);
  }
}