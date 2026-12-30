import 'package:docaap/core/theming/textstyle.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConfirmedMessage {
 static Widget confirmationMessage(String theRoleSelected ) {
    if (theRoleSelected.isEmpty) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 25.w),
        child: Text(
          'Selection is not optional — please choose a role to continue.',
          style: AppTextStyle.graywithw500,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        theRoleSelected == 'doctor'
            ? 'Are you sure you want to continue as a Doctor?'
            : 'Are you sure you want to continue as a Patient?',
        style: AppTextStyle.blackWithW700.copyWith(fontSize: 15.sp),
      ),
    );
  }

}