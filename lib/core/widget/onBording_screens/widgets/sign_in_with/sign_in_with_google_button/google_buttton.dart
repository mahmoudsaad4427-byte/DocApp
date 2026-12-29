import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../features/Auth/data/logic/cubit/cubit/cubit/sigin_in_with_google_cubit.dart';
import '../../../../../helpers/spacing.dart';
import '../../../../../theming/colors.dart';
import '../../../../../theming/textstyle.dart';

class GoogleButtton extends StatelessWidget {
  final String text;
  const GoogleButtton({required this.text ,});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 13.w),
      child: TextButton(
        onPressed: (){
          
          context.read<SiginInWithGoogleCubit>().signInWithGoogle();
          
        },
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
              'assets/svgs/gemini-svg.svg',
              width: 20.w,
              height: 20.h,
            ),

            Spacing.width(10.w),
            Text(text, style: AppTextStyle.AppleFacbookGoogleAndFacbookButtonStyle),
          ],
        ),
      ),
    );
  }
}
