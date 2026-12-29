import 'package:flutter/material.dart';

import '../../theming/textstyle.dart';

class DoctorSpeciality extends StatelessWidget {
  const DoctorSpeciality({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 7),
                      child: Text(
                        'Doctor Speciality',
                        style: AppTextStyle.Size18WieghtMeduimdarkblueColor,
                      ),
                    ),
                    Spacer(flex: 1),
                    Container(
                      margin: EdgeInsets.only(right: 8),
            
                      child: Text(
                        'See All',
                        style: AppTextStyle.blueWithW40013Size,
                      ),
                    ),
                  ],
                );
  }
}