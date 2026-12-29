import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class Spacing{
  static SizedBox Height(double height){
    return SizedBox(height: height.h,);
  }
  static SizedBox width(double width){
    return SizedBox(width: width.w,);
  }
}