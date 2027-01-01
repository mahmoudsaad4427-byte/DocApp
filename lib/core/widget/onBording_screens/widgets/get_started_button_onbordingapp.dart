import 'package:docaap/core/widget/home_page/home_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../theming/colors.dart';
import '../../../theming/textstyle.dart';
import '../../doctor_or_%20patient/role_selection_card.dart';

class GetStartedButton
 extends StatelessWidget {
   final String text;
  const GetStartedButton
  ({ required this.text, });
  void  navigattotheloginscreen (BuildContext context){
     Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        navigattotheloginscreen(context);
      },
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(ColorsManager.myblue),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: WidgetStateProperty.all(Size(double.infinity.w, 50.h),),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.dg)))
      ),
      child: Center(child: Text(text, style: AppTextStyle.loginButtonStyle)),
    );
  }
}
