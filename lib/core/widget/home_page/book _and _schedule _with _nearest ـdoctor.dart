import 'package:docaap/core/helpers/spacing.dart';
import 'package:docaap/core/theming/colors.dart';
import 'package:docaap/core/theming/textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookAndScheduleWithNearestDoctor extends StatelessWidget {
  const BookAndScheduleWithNearestDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 7.w),
          width: double.infinity,
          height: 200.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/png/Background.png'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 22.h,horizontal: 20.w
                      
                    ),
                    child: Text(
                      'Book and\nschedule with\nnearest doctor',maxLines: 3,
                      style: AppTextStyle.whiteWithsemiBoldAndSize17,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: Container(
                      width: 70.w,
                      height: 20.h,
                      color: ColorsManager.myWhite,
                      child: Center(
                        child: Text(
                          'Find Nearby',
                          style: AppTextStyle.blueWithW40013Size,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.width(25.w),
              ClipRRect(child: Image.asset('assets/png/Image copy.png',),)
            ],
          ),
        ),
      ],
    );
  }
}
