import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../helpers/spacing.dart';
import '../../theming/colors.dart';
import 'appbar_Home_screen.dart';
import 'book%20_and%20_schedule%20_with%20_nearest%20%D9%80doctor.dart';
import 'doctor_speciality.dart';
import 'horizontal_list_for_department.dart';
import 'recommendation_doctors_and_see_all_in-the-home_page.dart';
import 'virtical_list_of_doctors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static List<Widget> rowOfBar() {
    final List<String> items = [
      'assets/png/message-text.png',
      'assets/png/home-2.png',
      'assets/png/calendar-2 (1).png',
    ];

    final List<Widget> images = [];
    for (var i = 0; i < items.length; i++) {
      images.add(
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 8.w,
            vertical: 10.h,
          ),
          child: Image.asset(
            items[i],
            width: 32.w,
            height: 32.h,
            fit: BoxFit.contain,
          ),
        ),
      );
    }
    return images;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: 20.h,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                AppbarHomeScreen(),
                Spacing.Height(23.h),
                BookAndScheduleWithNearestDoctor(),
                Spacing.Height(24.h),
                DoctorSpeciality(),
                Spacing.Height(16.h),
                HorizontalListForDepartment(),
                Spacing.Height(12.h),
                RecommendationDoctorsAndSeeAllInthehomePage(),
                Spacing.Height(20.h),
                VirticalListOfDoctors(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
          decoration: BoxDecoration(
            color: Colors.white,
           
          
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ...rowOfBar(),
              CircleAvatar(
                radius: 22.r,
                backgroundColor: ColorsManager.lightergray,
                child: SvgPicture.asset(
                  'assets/svgs/notification_icon.svg',
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}