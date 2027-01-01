import 'package:docaap/core/widget/home_page/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../helpers/spacing.dart';
import '../../helpers/the_tilte_of_the_screen.dart';
import '../../theming/textstyle.dart';

class AppbarHomeScreen extends StatefulWidget {
  const AppbarHomeScreen({super.key});

  @override
  State<AppbarHomeScreen> createState() => _AppbarHomeScreenState();
}

class _AppbarHomeScreenState extends State<AppbarHomeScreen> {
   bool clickOn = false;

Widget searchAction(){
 return IconButton(onPressed: (){
 Navigator.push(context, MaterialPageRoute(builder: (_)=>SearchPage()));
   
 }, icon: Icon(Icons.search));
 
 
}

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
          searchAction()
        
        ],
      ),
    );
  }
}
