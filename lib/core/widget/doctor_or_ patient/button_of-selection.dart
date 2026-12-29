
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class ButtonOfselection extends StatelessWidget {
  final String text;

 final VoidCallback?  onPressed;


  const ButtonOfselection({required this.text ,required this.onPressed,});

  @override
  Widget build(BuildContext context) {
      bool selectedRole = onPressed == null;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 25.w),
      child: TextButton(
        onPressed: onPressed,

         
        
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(selectedRole?const Color.fromARGB(255, 108, 162, 243):ColorsManager.myblue),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: WidgetStateProperty.all(Size(double.infinity.w, 45.h)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.dg)),
          ),
        ),
        child: Container(margin: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Spacer(flex: 1,),
              Text(text, style: AppTextStyle.GetStartedButtonStyle,),
              Spacer(flex: 1),
              Icon(Icons.arrow_forward,size: 30, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
