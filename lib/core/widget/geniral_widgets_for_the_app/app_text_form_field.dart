import 'package:material_ui/material_ui.dart';

import '../../theming/colors.dart';
import '../../theming/textstyle.dart';

class AppTextFormField extends StatefulWidget {
  final String hinttext;
  final Color? bordarcolor;
  final bool? obscureText;
  final Widget? isobscuretext ;
  TextEditingController? controller;
  FormFieldValidator <String>? validator;
  
  
  AppTextFormField({required this.hinttext ,this.bordarcolor, this.obscureText, this.isobscuretext, this.controller ,  this.validator});

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText:widget.obscureText??false ,
      controller: widget.controller,
validator: widget.validator,
      style: AppTextStyle.inputtext,
      decoration: InputDecoration(
        
        contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 22),
        hintText: widget.hinttext, 
   
          suffixIcon: widget.isobscuretext,
          
          
          
          
        hintStyle:AppTextStyle.inputtext.copyWith(fontWeight: FontWeight.w400) ,
    filled: true,
    fillColor: ColorsManager.lightergray,
        enabledBorder: OutlineInputBorder(
          
          
          borderSide: BorderSide(color: ColorsManager.lightergray,width: 1.4),
          borderRadius: BorderRadius.circular(10),
        ),
        
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.myblue,width: 1.4),
          borderRadius: BorderRadius.circular(10),

        )
       
      ),
    );
  }
}
