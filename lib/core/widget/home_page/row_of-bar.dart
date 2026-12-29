import 'package:material_ui/material_ui.dart';

class RowOfBar {

  static List rowOfBar(){
    final List <String> items =['assets/png/Image copy.png','assets/png/home-2.png' ];
   final List <Widget> image = [];
    for (var i = 0; i < items.length; i++) {
      image.add(Image.asset(items[i],width: 50,height: 50,));
    }
    return image;
  }
}