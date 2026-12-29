import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../helpers/spacing.dart';
import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class HorizontalListForDepartment extends StatelessWidget {
  const HorizontalListForDepartment({super.key});

  @override
  Widget build(BuildContext context) {
    return   SizedBox(
                  height: 120.h,
                  child: ListView.builder(
                    itemCount: 8,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: index == 0 ? 0.0 : 25.w,
                        ),
                        child: Column(
                          children: [
                            CircleAvatar(
                              backgroundColor: ColorsManager.lightergray,
                              radius: 30.r,
                            ),
                            Spacing.Height(16.h),
                            Text(
                              'doctor',
                              style: AppTextStyle.Size12WieghtnormaldarkblueColor,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
  }
}