import 'package:flutter/material.dart';

import '../theming/textstyle.dart';

class GeneralDivider extends StatelessWidget {
  const GeneralDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                        children: [
                          Expanded(
                            child: Divider( ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'or continue with ',
                              style: AppTextStyle.graywithw500,
                            ),
                          ),
                          Expanded(
                            child: Divider(),
                          ),
                        ],
                      );
  }
}