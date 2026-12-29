import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/spacing.dart';
import '../../../../theming/colors.dart';
import '../../../../theming/textstyle.dart';

class AppleButtton
 extends StatelessWidget {
   final String text;
  
  const AppleButtton
  ({ required this.text, });
 

  @override
  Widget build(BuildContext context) {
    return Container(margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: TextButton(
       onPressed: ()  {
        
      },
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(ColorsManager.myWhite),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: WidgetStateProperty.all(Size(double.infinity.w, 50.h),),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.dg),side: BorderSide(color: ColorsManager.lightgray,width: 1.7)))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(margin: EdgeInsets.only(right: 5.w),
              child: SvgPicture.asset(
                'assets/svgs/gemini-svg (1).svg',
                width: 30.w,
                height: 30.h,
              ),
            ),
         
      
            Spacing.width(10.w),
            Container(margin: EdgeInsets.only(right: 9.w),
              child: Text(text, style: AppTextStyle.AppleFacbookGoogleAndFacbookButtonStyle)),
          ],
        ),
      ),
    );
  }
}
