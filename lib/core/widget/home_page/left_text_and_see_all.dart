import 'package:flutter/material.dart';

class LeftTextAndSeeAll extends StatelessWidget {
  final String text;
  final TextStyle AppTextStyle;
  const LeftTextAndSeeAll({required this.text,required this.AppTextStyle});

  @override
  Widget build(BuildContext context) {
    return  Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 7),
                    child: Text(
                      text,
                      style: AppTextStyle,
                    ),
                  ),
                  Spacer(flex: 1),
                  Container(
                    margin: EdgeInsets.only(right: 8),

                    child: Text(
                      text,
                      style: AppTextStyle,
                    ),
                  ),
                ],
              );
  }
}