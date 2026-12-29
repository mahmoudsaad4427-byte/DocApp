import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/spacing.dart';
import '../../../../../theming/colors.dart';
import '../../../../../theming/textstyle.dart';

class FacebookButtton extends StatelessWidget {
  final String text;

  const FacebookButtton({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: TextButton(
        onPressed: () {},
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(ColorsManager.myWhite),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: WidgetStateProperty.all(Size(double.infinity.w, 50.h)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.dg),side: BorderSide(color: ColorsManager.lightgray,width: 1.7)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/svgs/gemini-svg (3).svg',
              width: 28.w,
              height: 28.h,
            ),
      
            Spacing.width(10.w),
            Text(text, style: AppTextStyle.AppleFacbookGoogleAndFacbookButtonStyle),
          ],
        ),
      ),
    );
  }
}
