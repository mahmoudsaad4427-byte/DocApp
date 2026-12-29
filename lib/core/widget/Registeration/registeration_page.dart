import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/divider.dart';
import '../../helpers/spacing.dart';
import '../../helpers/the_tilte_of_the_screen.dart';
import '../../theming/textstyle.dart';
import '../geniral_widgets_for_the_app/app_text_form_field.dart';
import '../geniral_widgets_for_the_app/forgetpasswoed_page.dart';
import '../login_screen_doc_app/login_button.dart';
import '../onBording_screens/widgets/docLogoAndName.dart';
import '../onBording_screens/widgets/sign_in_with/sign_in_with_google_button/facebook.dart';
import '../onBording_screens/widgets/sign_in_with/sign_in_with_google_button/google_buttton.dart';

class Registerationscreen extends StatefulWidget {
  const Registerationscreen({super.key});
  @override
  State<Registerationscreen> createState() => _RegisterationscreenState();
}

class _RegisterationscreenState extends State<Registerationscreen> {
  TextFormField firstname = TextFormField();
  bool isobscuretext = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(
              horizontal: 33.w,
              vertical: 45.h,
            ),
            child: Column(
              children: [
                DocoLogoandName(),
                Spacing.Height(15.h),
                TheTilteOfTheScreen(
                  titleOfTheScreen: 'Create Doctor Account',
                  AppTextStyle: AppTextStyle.blueWithW700.copyWith(
                    fontSize: 25,
                  ),
                ),
                Spacing.Height(20.h),
                AppTextFormField(hinttext: ' First name'),
                Spacing.Height(10.h),
                Spacing.Height(10.h),
                AppTextFormField(hinttext: ' Last name'),
                Spacing.Height(10.h),
                Spacing.Height(10.h),
             ForgetpasswoedPage.buildPhoneInputField(context),
                Spacing.Height(10.h),
                Spacing.Height(10.h),
                AppTextFormField(hinttext: '  Enter your email'),
                Spacing.Height(10.h),
                Spacing.Height(10.h),
                AppTextFormField(hinttext: '   Enter your password', isobscuretext: GestureDetector(
                          onTap: () => setState(() {
                            isobscuretext = !isobscuretext;
                          }),
                          child: Icon(
                            isobscuretext ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey,
                          ),
                        ),),

                Spacing.Height(20.h),
                LoginButton(text: 'Create account'),
                Spacing.Height(15.h),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 25.w),
                  child: GeneralDivider(),
                ),
                Spacing.Height(10.h),
               GoogleButtton(text:' Continue with Google'),
                Spacing.Height(15.h),
                FacebookButtton(text: 'Continue with Facbook'),
                Spacing.Height(12),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'Already have an account? ',style: AppTextStyle.graywithw500,
                        children: [TextSpan(text: 'Log in',style: AppTextStyle.blueWithW700.copyWith(fontWeight: FontWeight.w400,fontSize:  17))],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
