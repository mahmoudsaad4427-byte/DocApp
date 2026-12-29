import 'package:docaap/core/widget/doctor_or_%20patient/button_of_selection.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/spacing.dart';
import '../../theming/textstyle.dart';
import '../doctor_or_%20patient/button_of-selection.dart';
import '../doctor_or_%20patient/patient.dart';
import '../login_screen_doc_app/loginscren.dart';

class TextAndLogo extends StatefulWidget {
  const TextAndLogo();

  @override
  State<TextAndLogo> createState() => _TextAndLogoState();
}

class _TextAndLogoState extends State<TextAndLogo> {
  bool isBig = false;
  String selectedrole = '';

  Widget whitecard(String contentOnTheCard, IconData icon, String role) {
    bool isSelected = selectedrole == role;
    final bool isOtherSelected = selectedrole != '' && !isSelected;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedrole = '';
          } else {
            selectedrole = role;
          }
        });
      },
      child: AnimatedScale(
        scale: isOtherSelected ? 0.80 : 1.0,
        duration: Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Opacity(
          opacity: isOtherSelected ? 0.25 : 1.0,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            width: double.infinity,
            height: 90.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? Color(0xFF16A34A) : Color(0xFF247CFF),
                width: isSelected ? 2.4 : 1.4,
              ),
              color: Color(0Xe4eeedf1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    contentOnTheCard,
                    style: AppTextStyle.docAndPatientSelection,
                  ),
                ),
                Spacing.width(10.w),
                Icon(icon),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget confirmationMessage() {
    if (selectedrole.isEmpty) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 25.w),
        child: Text(
          'Selection is not optional — please choose a role to continue.',
          style: AppTextStyle.graywithw500,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        selectedrole == 'doctor'
            ? 'Are you sure you want to continue as a Doctor?'
            : 'Are you sure you want to continue as a Patient?',
        style: AppTextStyle.blackWithW700.copyWith(fontSize: 15),
      ),
    );
  }

  void navigateToTheConfirmScreen(BuildContext context) {
    if (selectedrole == 'doctor') {
      // Navigate to the doctor confirmation screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => loginscreen()),
      );
    } else if (selectedrole == 'patient') {
      // Navigate to the patient confirmation screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Patient()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset('assets/svgs/doclogo.svg', width: 50.w, height: 50.h),
        Spacing.Height(8.h),
        Text(
          'How Will You Use DocDoc?',
          style: AppTextStyle.howYoWilUseDocDocApp,
        ),
        Spacing.Height(10.h),
        Text(
          'Choose how you like to get started.',
          style: AppTextStyle.graywithw500.copyWith(fontSize: 14.sp),
        ),
        Spacing.Height(20.h),

        Container(
          margin: EdgeInsets.only(left: 28..w),
          child: Align(
            alignment: AlignmentGeometry.topLeft,
            child: Text(
              'Select your role',
              style: AppTextStyle.blackWithW700.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        Spacing.Height(20.h),
        whitecard('I am a doctor', Icons.medical_services_outlined, 'doctor'),
        Spacing.Height(20.h),
        whitecard('I am a patient', Icons.person, 'patient'),
        Spacing.Height(20.h),
        confirmationMessage(),
        Spacing.Height(10.h),
        SelectionButton(
          text: 'Continue',
          onPressed: selectedrole.isNotEmpty
              ? () => navigateToTheConfirmScreen(context)
              : null,
        ),
        Spacing.Height(16.h),
      ],
    );
  }
}
