import 'package:docaap/core/widget/doctor_or_%20patient/doctor.dart';
import 'package:docaap/core/widget/login_screen_doc_app/loginscren.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NavigateToDoctorScreenAndPatient {


  static void navigateToTheConfirmScreen(BuildContext context, String theRoleSelected) {
  
    if (theRoleSelected == 'doctor') {
      // Navigate to the doctor confirmation screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => loginscreen()),
      );
    } else if (theRoleSelected == 'patient') {
      // Navigate to the patient confirmation screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Doctor()),
      );
    }
  }
}