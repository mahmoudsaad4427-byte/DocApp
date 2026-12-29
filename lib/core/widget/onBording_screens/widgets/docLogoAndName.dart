import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../theming/textstyle.dart';

class DocoLogoandName extends StatelessWidget {
  const DocoLogoandName({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [SvgPicture.asset(
      'assets/svgs/doclogo.svg',
      width: 39.w,
      height: 39.h,
    ),
    SizedBox(width: 10.w,),
    Text('DocDoc',style: 
    AppTextStyle.blackWithW700,),
    
    ],);
    
    
  }
}
