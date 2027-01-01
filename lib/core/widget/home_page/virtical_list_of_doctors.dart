import 'package:docaap/core/widget/home_page/build_bloc_consumer_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../helpers/spacing.dart';
import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class VirticalListOfDoctors extends StatelessWidget {
  const VirticalListOfDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return BuildBlocConsumerHomeScreen();
  }
}
