import 'package:docaap/core/widget/onBording_screens/widgets/docLogoAndName.dart'
    show DocoLogoandName;
import 'package:docaap/core/widget/onBording_screens/widgets/get_started_button_onbordingapp.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/spacing.dart';
import '../../theming/textstyle.dart';
import 'doctor_Image_and_text.dart';

class OnbordingScreen extends StatelessWidget {
  OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DocoLogoandName(),
                Spacing.Height(35.h),
                DoctorImageAndText(),
                Spacing.Height(8.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      Container(
                        child: Text(
                          'Manage and schedule all of your medical\n appointments easily with Docdoc to get a new experience.',

                          textAlign: TextAlign.center,
                          style: AppTextStyle.graywithw500.copyWith(
                            height: 1.5,
                          ),
                        ),
                      ),
                      Spacing.Height(20.h),
                      GetStartedButton(text: 'Get Started'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
