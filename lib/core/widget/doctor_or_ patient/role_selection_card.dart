import 'package:docaap/core/theming/textstyle.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/button_of_selection.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/confirmed_message.dart';
import 'package:docaap/core/widget/doctor_or_%20patient/navigate_to_Doctor_screen_and_patient.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/spacing.dart';
import '../doctor_or_%20patient/text_and_logo.dart';

class RoleSelectionCardScreen extends StatefulWidget {
  const RoleSelectionCardScreen({super.key});

  @override
  State<RoleSelectionCardScreen> createState() => _RoleSelectionCardState();
}

class _RoleSelectionCardState extends State<RoleSelectionCardScreen> {
  String theRoleSelected = '';

  Widget whitecard(String contentOnTheCard, IconData icon, String role) {
    bool isSelected = theRoleSelected == role;
    final bool isOtherSelected = theRoleSelected != '' && !isSelected;

    return GestureDetector(
      onTap: () {
        setState(() => theRoleSelected = isSelected ? '' : role);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 249, 253, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Spacing.Height(20.h),
                    TextAndLogo(),
                    Spacing.Height(20.h),
                    whitecard(
                      'I am a doctor',
                      Icons.medical_services_outlined,
                      'doctor',
                    ),
                    Spacing.Height(20.h),
                    whitecard('I am a patient', Icons.person, 'patient'),
                    Spacing.Height(20.h),
                    ConfirmedMessage.confirmationMessage(theRoleSelected),
                    Spacing.Height(10.h),
                    SelectionButton(
                      text: 'Continue',
                      onPressed: theRoleSelected.isNotEmpty
                          ? () =>
                                NavigateToDoctorScreenAndPatient.navigateToTheConfirmScreen(
                                  context,
                                  theRoleSelected,
                                )
                          : null,
                    ),
                    Spacing.Height(16.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
