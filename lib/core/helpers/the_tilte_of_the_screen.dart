import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TheTilteOfTheScreen extends StatelessWidget {
   TheTilteOfTheScreen({required this.titleOfTheScreen, required this.AppTextStyle});
  final String titleOfTheScreen;
 TextStyle AppTextStyle ;


  @override
  Widget build(BuildContext context) {
   
    return Container(margin: EdgeInsets.symmetric(horizontal: 12.w), child: Text(titleOfTheScreen,style:AppTextStyle ,
            textAlign: TextAlign.center,
            ),);
  } 
}