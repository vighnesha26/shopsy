import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utils/custom_colors.dart';
import '../utils/test_style.dart';

class CustomRowWidget extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final Function(dynamic) onChange;
  final String? Function(dynamic)? validator;
  final Color? textColor;
  final bool? isPassword;
  final Color? textFieldBgColor;
  final bool? isEditable;
  final String? hintText;

  const CustomRowWidget({
    required this.label,
    required this.controller,
    required this.onChange,
    this.validator,
    this.textColor,
    this.isPassword,
    this.textFieldBgColor,
    this.isEditable,
    this.hintText,
    Key? key,
  }) : super(key: key);

  @override
  _CustomRowWidgetState createState() => _CustomRowWidgetState();
}

class _CustomRowWidgetState extends State<CustomRowWidget> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10, bottom: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            child: Text(widget.label,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: CustomColors.rgba2020201,
                    fontWeight: FontWeight.w900)),
          ),
          SizedBox(height: 10),
          SizedBox(
            width: 150,
            child: TextFormField(
              obscureText: widget.isPassword == true ? _isObscured : false,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: CustomColors.rgba2020201, fontWeight: FontWeight.w900),
              validator: widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Value';
                    }
                    return null;
                  },
              enabled: widget.isEditable ?? true,
              onChanged: widget.onChange,
              controller: widget.controller,
              cursorColor: CustomColors.rgba2402452501,
              decoration: InputDecoration(
                suffixIcon: widget.isPassword == true
                    ? InkWell(
                        child: Icon(
                          _isObscured ? Icons.visibility : Icons.visibility_off,
                        ),
                        onTap: () {
                          setState(() {
                            _isObscured = !_isObscured;
                          });
                        },
                      )
                    // IconButton(
                    //   icon:
                    //   Icon(
                    //     _isObscured
                    //         ? Icons.visibility
                    //         : Icons.visibility_off,
                    //   ),
                    //   onPressed: () {
                    //     setState(() {
                    //       _isObscured = !_isObscured; // Toggle visibility
                    //     });
                    //   },
                    // )
                    : null,
                filled: true,
                fillColor:
                    widget.textFieldBgColor ?? CustomColors.rgba2402452501,
                focusColor: CustomColors.rgba2402452501,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: widget.hintText ?? "Enter Value",
                hintStyle: TextStyle(
                  color: CustomColors.rgba1601651861,
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget CustomRowWidget(
//     {required String label,
//     required TextEditingController controller,
//     required Function(dynamic) onChange,
//       String? Function(dynamic)? validator,
//       Color? textColor,
//      bool? isPassword,
//       Color? textFieldBgColor,
//       bool? isEditable,
//     String? hintText}){
//   bool _isObscured = true;
//   return  Padding(
//     padding: EdgeInsets.only(top: 1.h,bottom: 1.h),
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         SizedBox(
//           // width: widgetSize(
//           //     desktop: 8.w,
//           //     tablet: 10.w,
//           //     mobile: 30.w),
//           child: Text(
//             label,
//             style: MyCustomTextStyle.bold500BlackTextStyle(
//                 fontSize: widgetSize(
//                     desktop: 12.sp,
//                     tablet: 12.sp,
//                     mobile: 16.sp), color:   textColor?? CustomColors.rgba5052621 ),
//           ),
//         ),
//         SizedBox(height: 0.5.h,),
//         SizedBox(
//           width: widgetSize(
//               desktop: 10.w,
//               tablet: 15.w,
//               mobile: 80.w),
//           child: TextFormField(
//
//             obscureText: isPassword! ? _isObscured : false,  // Show/hide password text
//
//             style: MyCustomTextStyle.bold500BlackTextStyle(
//               fontSize: widgetSize(
//                   desktop: 10.5.sp,
//                   tablet: 10.sp,
//                   mobile: 14.sp),
//               color: CustomColors.rgba0001,),
//             validator:validator
//                 ?? (value) {
//                   if (value == null || value.isEmpty ) {
//                     return 'Please Enter Value';
//                   }
//                   return null;
//                 },
//             enabled: isEditable ?? true,
//
//             onChanged: onChange,
//             controller: controller,
//             cursorColor: CustomColors.rgba2402452501,
//             decoration: InputDecoration(
//               suffixIcon: isPassword==true ? IconButton(
//                 icon: Icon(
//                   _isObscured ? Icons.visibility : Icons.visibility_off,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     _isObscured = !_isObscured;  // Toggle password visibility
//                   });
//                 },
//               ) : null,
//               filled: true,
//               fillColor: CustomColors.rgba2402452501,
//               focusColor: CustomColors.rgba2402452501,
//               border: OutlineInputBorder(
//                 borderSide: BorderSide.none,
//                   // borderSide:  BorderSide(
//                   //     color:  CustomColors.rgba2402452501),
//                   borderRadius:
//                   BorderRadius.circular(10)),
//               hintText: hintText ?? "Enter Value",
//               hintStyle: TextStyle(
//                   color: CustomColors.rgba1601651861,
//                   fontStyle: FontStyle.italic,
//                   fontSize: 14.sp),
//             ),
//           ),
//         )
//       ],
//     ),
//   );
//
//   /// label and textfield in a row
//   // return  Padding(
//   //   padding: EdgeInsets.only(top: 1.h,bottom: 1.h),
//   //   child: Row(
//   //     mainAxisAlignment: MainAxisAlignment.center,
//   //     crossAxisAlignment: CrossAxisAlignment.center,
//   //     children: [
//   //       SizedBox(
//   //         width: widgetSize(
//   //             desktop: 8.w,
//   //             tablet: 10.w,
//   //             mobile: 14.w),
//   //         child: Text(
//   //           label,
//   //           style: MyCustomTextStyle.bold500BlackTextStyle(
//   //               fontSize: widgetSize(
//   //                   desktop: 12.sp,
//   //                   tablet: 12.sp,
//   //                   mobile: 12.sp)),
//   //         ),
//   //       ),
//   //       SizedBox(
//   //         width: widgetSize(
//   //             desktop: 10.w,
//   //             tablet: 15.w,
//   //             mobile: 20.w),
//   //         child: TextFormField(
//   //
//   //
//   //           style: MyCustomTextStyle.bold500BlackTextStyle(
//   //               fontSize: widgetSize(
//   //                   desktop: 10.5.sp,
//   //                   tablet: 10.sp,
//   //                   mobile: 14.sp),
//   //               color: CustomColors.rgba0001,),
//   //           validator:validator
//   //               ?? (value) {
//   //             if (value == null || value.isEmpty ) {
//   //               return 'Please Enter Value';
//   //             }
//   //             return null;
//   //           },
//   //           enabled: isEditable ?? true,
//   //
//   //           onChanged: onChange,
//   //           controller: controller,
//   //           cursorColor: CustomColors.rgba12831151,
//   //           decoration: InputDecoration(
//   //             fillColor: CustomColors.rgba1641641641,
//   //             focusColor: CustomColors.rgba1641641641,
//   //             border: OutlineInputBorder(
//   //                 borderSide: const BorderSide(
//   //                     color: Color.fromRGBO(
//   //                         184, 184, 184, 1)),
//   //                 borderRadius:
//   //                 BorderRadius.circular(10)),
//   //             hintText: hintText ?? "Enter Value",
//   //             hintStyle: TextStyle(
//   //                 color: CustomColors.rgba1641641641,
//   //                 fontStyle: FontStyle.italic,
//   //                 fontSize: 11.sp),
//   //           ),
//   //         ),
//   //       )
//   //     ],
//   //   ),
//   // );
// }
