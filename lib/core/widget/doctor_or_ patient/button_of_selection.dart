import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class SelectionButton extends StatelessWidget {
  final String text;

  final VoidCallback? onPressed;

  const SelectionButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    bool isDisabled = onPressed == null;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 25.w,vertical: 40.h),
      child: TextButton(
        onPressed: onPressed,

        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            isDisabled
                ? const Color.fromARGB(255, 108, 162, 243)
                : ColorsManager.myblue,
          ),

          minimumSize: WidgetStateProperty.all(Size(double.infinity, 45.h)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          ),
        ),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Text(text, style: AppTextStyle.GetStartedButtonStyle),
              Spacer(),
              Icon(Icons.arrow_forward, size: 30, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
