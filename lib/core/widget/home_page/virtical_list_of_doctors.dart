import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../helpers/spacing.dart';
import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class VirticalListOfDoctors extends StatelessWidget {
  const VirticalListOfDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 8,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) => Container(
        margin: EdgeInsets.only(bottom: 12),

        child: Row(
          children: [
            Container(
              width: 130.w,
              height: 110.h,
              decoration: BoxDecoration(
                color: ColorsManager.darkblue,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            Spacing.width(16.w),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Doctor name',style: AppTextStyle.graywithw500),
                  Spacing.Height(12.h),
                   Text('The medical Department',style: AppTextStyle.graywithw500,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
