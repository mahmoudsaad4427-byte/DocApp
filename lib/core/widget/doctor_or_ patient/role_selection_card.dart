import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/spacing.dart';
import '../doctor_or_%20patient/text_and_logo.dart';

class RoleSelectionCard extends StatelessWidget {
  const RoleSelectionCard({super.key});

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
                  children: [Spacing.Height(20.h), TextAndLogo()],
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
