import 'package:flutter/cupertino.dart';

class KpiControllers {
  final TextEditingController kpiSearch=TextEditingController();
  final TextEditingController weight=TextEditingController();
  String ?kpiName;
  int ?weightlable;

KpiControllers({this.kpiName,this.weightlable});
// BucketControllers( this.description,  this.min,  this.max);
}