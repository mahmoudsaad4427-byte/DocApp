import 'package:docaap/core/widget/home_page/SeeAllRecommendationOfDoctorsInTheHomePage.dart';
import 'package:flutter/material.dart';

import '../../theming/textstyle.dart';

class RecommendationDoctorsAndSeeAllInthehomePage extends StatelessWidget {
  const RecommendationDoctorsAndSeeAllInthehomePage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 7),
                      child: Text(
                        'Recommendation Doctor',
                        style: AppTextStyle.Size18WieghtMeduimdarkblueColor,
                      ),
                    ),
                    Spacer(flex: 1),
                    Container(
                      margin: EdgeInsets.only(right: 8),
            
                      child: GestureDetector(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Seeallrecommendationofdoctorsinthehomepage()));},
                        child: Text(
                          'See All',
                          style: AppTextStyle.blueWithW40013Size,
                        ),
                      ),
                    ),
                  ],
              
                );
  }
}