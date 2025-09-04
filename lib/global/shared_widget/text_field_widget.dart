// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

import '../utils/custom_colors.dart';

class TextFieldWidget extends StatelessWidget {
  Function(String value)? onChanged;
  Function(String value)? onSubmit;
 String? Function(String? value)? validator;
  Function()? onTap;
  TextEditingController controller;
  String hintText;
  var suffixIcon;
  var decoration;
  var hintStyle;
  var style;
  Function(String value)? onClick;
  var initialValue;
  var border;
  bool? isEnable;
  bool? readOnly;

  var obscure;
  TextFieldWidget(
      {Key? key,
      this.onChanged,
      this.obscure,
      this.onSubmit,
      this.onTap,
        this.validator,
      this.style,
      required this.controller,
      required this.hintText,
      this.suffixIcon,
      this.decoration,
      this.hintStyle,
      this.initialValue,
      this.border,
      this.isEnable,
      this.readOnly,
      this.onClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      enabled: isEnable,
      obscureText: obscure,
      onChanged: onChanged,
      controller: controller,
      validator: validator,
      initialValue: initialValue,
      // style: TextStyle(fontSize: 17, fontWeight: FontWeight.normal),
      style: style,
      // onFieldSubmitted: onClick,
      onFieldSubmitted: onSubmit,
      readOnly: readOnly!,
      decoration: InputDecoration(
        filled: true,
        fillColor: CustomColors.rgba2352352351,
        hintText: hintText,
        suffixIcon: suffixIcon,
        hintStyle: TextStyle(
          // backgroundColor: CustomColors.rgba2352352351,
          fontStyle: FontStyle.italic,
          color: CustomColors.rgba1501551601,
          fontWeight: FontWeight.w300,
          fontSize: 17,
        ),
        border: border,
      ),
      keyboardType: TextInputType.text,
    );
  }
}
