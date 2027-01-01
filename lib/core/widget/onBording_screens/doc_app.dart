import 'package:docaap/core/features/Auth/data/logic/cubit/cubit/cubit/cubit/doctor_name_andage_cubit.dart';
import 'package:docaap/core/features/Auth/data/repos/home_page_repo.dart';
import 'package:docaap/core/networking/api_survices_home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../features/Auth/data/auth_repository_with_password.dart';
import '../../features/Auth/data/logic/auth_repo_with_google.dart';
import '../../features/Auth/data/logic/cubit/cubit/cubit/sigin_in_with_google_cubit.dart';
import '../../features/Auth/data/logic/cubit/cubit/sign_in_with_password_cubit.dart';
import '../../routing/routes.dart';
import '../../routing/routing_screens.dart';
import '../../theming/colors.dart';

class DocApp extends StatelessWidget {
  DocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(375, 812),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => SignInWithPasswordCubit(
              AuthRepository(Supabase.instance.client),
            ),
            
          ),
          BlocProvider(create: (context)=>SiginInWithGoogleCubit(AuthRepoWithGoogle())),
          BlocProvider(create: (context)=>DoctorNameAndageCubit(HomePageRepo(ApiSurvicesHomePage())))
          
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: false,
            primaryColor: ColorsManager.myblue,
            scaffoldBackgroundColor: Colors.white,
          ),
          onGenerateRoute: AppRouter().generateRoute,
          initialRoute: Routes.onBoardingScreen,
        ),
      ),
    );
  }
}
