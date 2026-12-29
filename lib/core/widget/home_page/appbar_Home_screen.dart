import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../helpers/spacing.dart';
import '../../helpers/the_tilte_of_the_screen.dart';
import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class AppbarHomeScreen extends StatelessWidget {
  const AppbarHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TheTilteOfTheScreen(
                titleOfTheScreen: 'Hi ,omar',
                AppTextStyle: AppTextStyle.blackWithW700,
              ),
              Spacing.Height(5.h),
              TheTilteOfTheScreen(
                titleOfTheScreen: 'How Are you Today?',
                AppTextStyle: AppTextStyle.graywithw500,
              ),
            ],
          ),
           Spacer(flex: 1,),
          IconButton(onPressed: (){}, icon: Icon(Icons.search,size: 30.r,)),
        
        ],
      ),
    );
  }
}
