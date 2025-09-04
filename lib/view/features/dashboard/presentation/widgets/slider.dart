// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:ricehub/core/responsive/responsive_sizer/responsive_sizer.dart';
//
// import '../../../../../global/utils/assets_path.dart';
//
// class CustomSlider extends StatelessWidget {
//   CustomSlider({super.key});
// final CarouselSliderController _controller = CarouselSliderController();
//   List sliderImage = [
//     AssetsPath.indrayaniLarge,
//     AssetsPath.indrayaniSmall,
//     AssetsPath.kolam,
//     AssetsPath.ambemohar,
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.red,
//       height: 50.h,
//       width: 60.w,
//       // decoration:
//       //     BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(10))),
//       child: CarouselSlider.builder(
//         carouselController:_controller ,
//           itemCount: sliderImage.length,
//           itemBuilder: (context, index, rindex) {
//
//            return Image.asset(
//                fit: BoxFit.fitWidth,
//                sliderImage[index]);
//           },
//
//           options: CarouselOptions(
//
//               enlargeCenterPage: true,
//               reverse: false,
//               autoPlay: true,
//               autoPlayAnimationDuration: Duration(seconds: 3),
//               autoPlayInterval: Duration(seconds: 1),
//               pauseAutoPlayOnTouch: true
//           )),
//     );
//
//
//   }
// }
//
///
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../../../../../global/utils/assets_path.dart';

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../../../../../global/utils/assets_path.dart';

class CustomSlider extends StatefulWidget {
  CustomSlider({super.key});

  @override
  _CustomSliderState createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  final CarouselSliderController _controller = CarouselSliderController();

  List<String> sliderImage = [
    AssetsPath.indrayaniLarge,
    AssetsPath.indrayaniSmall,
    AssetsPath.kolam,
    AssetsPath.ambemohar,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(

     // decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),
      width: double.infinity,
      // Ensures the container takes the full width
      child: CarouselSlider.builder(
        carouselController: _controller,
        itemCount: sliderImage.length,
        itemBuilder: (context, index, realIndex) {
          return Container(
           decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),

            width: MediaQuery.of(context).size.width,
            child:           Image.asset(
              sliderImage[index],
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),

            // child: FittedBox(
            //   fit: BoxFit.fill, // Ensures the image takes the full width
            //   child:
            //   Image.asset(
            //     sliderImage[index],
            //     filterQuality: FilterQuality.high,
            //   ),
            // ),
          );
        },
        options: CarouselOptions(
          animateToClosest: true,
          aspectRatio: 2,
          enlargeCenterPage: true,
          reverse: false,
          autoPlay: true,
          autoPlayAnimationDuration: const Duration(seconds: 1),
          autoPlayInterval: const Duration(seconds: 2),
          pauseAutoPlayOnTouch: true,
          viewportFraction: 1.0, // Ensures each image takes up the full width of the screen
        ),
      ),
    );
  }
}

