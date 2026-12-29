import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/Auth/data/logic/cubit/cubit/sign_in_with_password_cubit.dart';
import '../../helpers/spacing.dart';
import '../../theming/textstyle.dart';
import '../Registeration/registeration_page.dart';
import '../geniral_widgets_for_the_app/app_text_form_field.dart';
import '../onBording_screens/widgets/sign_in_with/sign_in_with_apple.dart';
import '../onBording_screens/widgets/sign_in_with/sign_in_with_google_button/facebook.dart';
import '../onBording_screens/widgets/sign_in_with/sign_in_with_google_button/google_buttton.dart';
import 'lib/core/widget/login_screen_doc_app/build_block_consumer_login_page_password_auth.dart';
import 'lib/core/widget/login_screen_doc_app/build_block_consumer_login_page_sign_with_google.dart';
import 'login_button.dart';
import 'thesecoundtextinrheloginscreen.dart';
import 'welcomeBaketext.dart';

class loginscreen extends StatefulWidget {
  const loginscreen();

  @override
  State<loginscreen> createState() => _loginscreenState();
}

class _loginscreenState extends State<loginscreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isobscuretext = true;

  @override
  Widget build(BuildContext context) {
    return BuildBlockConsumerLoginPagePasswordAuth(
      Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 33.w, vertical: 45.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Welcomebaketext(),
                        Spacing.width(5.w),
                        SvgPicture.asset(
                          'assets/svgs/doclogo.svg',
                          width: 33.w,
                          height: 33.h,
                        ),
                      ],
                    ),

                    Spacing.Height(10.h),
                    Thesecoundtextinrheloginscreen(),
                    Spacing.Height(30.h),
                    AppTextFormField(
                      hinttext: 'Enter your email',
                      controller: email,
                      validator: validateEmail,
                    ),
                    Spacing.Height(20.h),
                    Container(
                      margin: EdgeInsets.only(bottom: 5),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: GestureDetector(
                          onTap: () {},
                          child: GestureDetector(
                            onTap: () {},
                            child: Text(
                              'Forgot password?',
                              style: AppTextStyle.forgetpasswordtext,
                            ),
                          ),
                        ),
                      ),
                    ),
                    AppTextFormField(
                      hinttext: ' Enter your password',
                      validator: validatepassword,
                      controller: password,
                      obscureText: isobscuretext,
                      isobscuretext: GestureDetector(
                        onTap: () => setState(() {
                          isobscuretext = !isobscuretext;
                        }),
                        child: Icon(
                          isobscuretext
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ), 
                      ),
                    ),
                    Spacing.Height(15.h),
                    LoginButton(
                      text: 'Login',
                      onPrressed: () {
                        final isValied = _formKey.currentState!.validate();
                        if (!isValied) return;

                        FocusScope.of(context).unfocus();
                        context.read<SignInWithPasswordCubit>().signIn(
                          email: email.text.toLowerCase(),
                          password: password.text,
                        );
                        setState(() {
                          
                        });
                      },
                    ),
                    Spacing.Height(7.h),
                    Container(
                      margin: EdgeInsets.only(bottom: 5),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'New to DocDoc?',
                              style: AppTextStyle.thetextafterloginbutton,
                            ),
                            Spacing.width(5.w),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Registerationscreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Create new account',
                                style: AppTextStyle.forgetpasswordtext,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacing.Height(28.h),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.grey.shade300,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'or continue with ',
                            style: AppTextStyle.graywithw500,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.grey.shade300,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    Spacing.Height(25.h),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10.w),
                      child: BuildBlockConsumerLoginPageSignWithGoogle(child: GoogleButtton(text: 'Continue with Google')),
                    ),
                    Spacing.Height(15.h),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: AppleButtton(text: 'Continue with Apple'),
                    ),
                    Spacing.Height(15.h),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      child: FacebookButtton(text: 'Continue with Facebook'),
                    ),
                    Spacing.Height(15.h),
                    Container(
                      margin: EdgeInsets.only(left: 12.h),
                      alignment: Alignment.center,
                      child: Text.rich(
                        TextSpan(
                          text: 'By continuing you agree to our ',
                          style: AppTextStyle.graywithw500.copyWith(
                            fontSize: 12.sp,
                          ),
                          children: [
                            TextSpan(
                              text: 'Terms of Service',
                              style: AppTextStyle.blackWithW700.copyWith(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: ' and ',
                              style: AppTextStyle.graywithw500.copyWith(
                                fontSize: 12.sp,
                              ),
                            ),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: AppTextStyle.blackWithW700.copyWith(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  if (text.isEmpty) {
    return 'Please enter your email';
  }
  if (!emailRegex.hasMatch(text)) {
    return 'Invalid email address';
  }
  return null;
}

String? validatepassword(String? value) {
  final text = value ?? '';

  if (text.isEmpty) {
    return 'Please enter your password';
  }
  if (text.length < 6) {
    return 'Please enter a valid password';
  }
  return null;
}
