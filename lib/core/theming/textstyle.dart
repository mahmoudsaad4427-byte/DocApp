import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/font_weight.dart';
import 'colors.dart';

class AppTextStyle {
  static TextStyle blackWithW700 = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color: Colors.black
  );
  static TextStyle blueWithW700 = TextStyle(
    fontSize: 35.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color: ColorsManager.myblue
  );
  static TextStyle graywithw500 = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontsWeight.medium,
    color: ColorsManager.myblue,
    height: 1.5,
    letterSpacing: 1.3,
    
   
  );
  static TextStyle AppleFacbookGoogleAndFacbookButtonStyle = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color:ColorsManager.darkblue,
   
  );
  static TextStyle GetStartedButtonStyle = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color:Colors.white ,
   
  );
  static TextStyle whiteWithsemiBoldAndSize17 = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontsWeight.semiBold,
    letterSpacing: -0.5,
    color:Colors.white ,
    height:2,
    overflow:  TextOverflow.ellipsis,
    
   
  );
  static TextStyle loginButtonStyle = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color:Colors.white ,
   
  );
   static TextStyle welcomeBakeBoldWithBlueColor = TextStyle(
    fontSize: 30 .sp,
    fontWeight: FontsWeight.bold,
    color: ColorsManager.darkblue,
   
  );
   static TextStyle inputtext = TextStyle(
    fontSize: 11.sp,
    fontWeight: FontsWeight.normal,
    letterSpacing: -0.5,
    color: Colors.black,
   
  );
   static TextStyle forgetpasswordtext = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontsWeight.normal,
    letterSpacing: -0.5,
    color: ColorsManager.forgotpassword,
   
  );
   static TextStyle thetextafterloginbutton = TextStyle(
    fontSize: 13.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color: ColorsManager.darkblue,
   
  );
   static TextStyle howYoWilUseDocDocApp = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontsWeight.bold,
    color: ColorsManager.darkblue,
   
  );
   static TextStyle docAndPatientSelection = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontsWeight.bold,
    letterSpacing: -0.5,
    color: ColorsManager.myblue,
   
  );
   static TextStyle Size18WieghtMeduimdarkblueColor = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontsWeight.medium,
    
    color: ColorsManager.darkblue,
   
  );
   static TextStyle blueWithW40013Size = TextStyle(
    fontSize: 10.sp,
    fontWeight: FontsWeight.medium,
    
    color: ColorsManager.myblue,
   
  );
   static TextStyle Size12WieghtnormaldarkblueColor = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontsWeight.normal,
    
    color: ColorsManager.darkblue,
   
  );
}