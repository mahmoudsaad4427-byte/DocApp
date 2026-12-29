import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/Auth/data/logic/cubit/cubit/sign_in_with_password_cubit.dart';
import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class LoginButton extends StatefulWidget {
  final VoidCallback? onPrressed;

  final String text;



  LoginButton({required this.text,  this.onPrressed});

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<SignInWithPasswordCubit, bool>(
      (cubit) => cubit.state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      ),
    );
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextButton(
        onPressed: 
          isLoading ? null : widget.onPrressed,
      
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(ColorsManager.myblue),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          minimumSize: WidgetStateProperty.all(Size(double.infinity.w, 45.h)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.dg)),
          ),
        ),
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: ColorsManager.lightergray,
                ),
              )
            : Text(widget.text, style: AppTextStyle.GetStartedButtonStyle),
      ),
    );
  }
}
