import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theming/textstyle.dart';

class DoctorImageAndText extends StatelessWidget {
  const DoctorImageAndText({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        SvgPicture.asset('assets/svgs/Group.svg'),
       
        Container( foregroundDecoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.white,Colors.white.withOpacity(0)],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        stops: [0.10,0.4]
        )),
          
          child:  Image.asset('assets/svgs/Image.png'),),

        Positioned(
          bottom: 10,
          left: 0,
          right: 0,
          child: Text(
            'Best Doctor\n Appointment App',
            style: AppTextStyle.blueWithW700.copyWith(height: 1.3),
            textAlign: TextAlign.center,
            
          ),
        ),
      ],
      
    );
  }
}
