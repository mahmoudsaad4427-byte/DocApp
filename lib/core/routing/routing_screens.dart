import 'package:material_ui/material_ui.dart';

import '../widget/login_screen_doc_app/loginscren.dart';
import '../widget/onBording_screens/onbording_screen.dart';
import 'routes.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (context) => OnbordingScreen());

      case Routes.HomePage:
        return MaterialPageRoute(
          builder: (context) => loginscreen()
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('no page'))),
        );
    }
  }
}
