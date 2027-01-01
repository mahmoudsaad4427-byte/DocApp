import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/spacing.dart';
import '../../theming/textstyle.dart';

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
              style: AppTextStyle.howYoWilUseDocDocApp,
            ),
          ),
        ),
      ],
    );
  }
}
