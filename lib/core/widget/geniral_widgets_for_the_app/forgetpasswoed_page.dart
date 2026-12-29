import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../../theming/colors.dart';

class ForgetpasswoedPage {
  static Widget buildPhoneInputField(BuildContext context) {
    return PhoneFormField(
      initialValue: PhoneNumber(isoCode: IsoCode.EG, nsn: ''),
      countrySelectorNavigator: CountrySelectorNavigator.modalBottomSheet(),
      decoration: InputDecoration(
        fillColor: ColorsManager.lightergray,
        filled: true,
        hintText: 'Phone Number',
        hintStyle: GoogleFonts.poppins(
          fontSize: 13,
          color: ColorsManager.darkblue,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: ColorsManager.myblue,width: 1.4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      validator: PhoneValidator.compose([
        PhoneValidator.required(
          context,
          errorText: 'Please enter your phone number',
        ),
        PhoneValidator.validMobile(context, errorText: 'Invalid mobile number'),
      ]),
      onChanged: (_) {},
    );
  }
}