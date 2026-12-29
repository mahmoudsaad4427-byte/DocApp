import 'package:flutter/widgets.dart';

import '../../theming/textstyle.dart';

class Thesecoundtextinrheloginscreen extends StatelessWidget {
  const Thesecoundtextinrheloginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      child: Text(
        maxLines: 2,
        
      ' We are excited to have you back cant wait to see what youve been up to since you last logged in.',
        style: AppTextStyle.graywithw500.copyWith(fontSize: 13),
      ),
    );
  }
}