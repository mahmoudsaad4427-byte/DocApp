import 'package:flutter/widgets.dart';

import '../../theming/textstyle.dart';

class Welcomebaketext extends StatelessWidget {
  const Welcomebaketext({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Welcome to ',
      style: AppTextStyle.welcomeBakeBoldWithBlueColor,
    );
  }
}
