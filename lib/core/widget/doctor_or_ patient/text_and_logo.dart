import 'package:docaap/core/widget/doctor_or_%20patient/button_of_selection.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/confirmed_message.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/doctor.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/navigate_to_Doctor_screen_and_patient.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import '../../helpers/spacing.dart';
import '../../theming/textstyle.dart';

import '../login_screen_doc_app/loginscren.dart';

class TextAndLogo extends StatefulWidget {
  const TextAndLogo();

  @override
  State<TextAndLogo> createState() => _TextAndLogoState();
}

class _TextAndLogoState extends State<TextAndLogo> {
 

  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset('assets/svgs/doclogo.svg', width: 50.w, height: 50.h),
        Spacing.Height(8.h),
        Text(
          'How Will You Use DocDoc?',
          style: AppTextStyle.howYoWilUseDocDocApp,
        ),
        Spacing.Height(10.h),
        Text(
          'Choose how you like to get started.',
          style: AppTextStyle.graywithw500.copyWith(fontSize: 14.sp),
        ),
        Spacing.Height(20.h),

        Container(
          margin: EdgeInsets.only(left: 28.w),
          child: Align(
            alignment: AlignmentGeometry.topStart,
            child: Text(
              'Select your role',
              style: AppTextStyle.blackWithW700.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
       
      ],
    );
  }
}
