import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hala_chat/providers/user_provider.dart';
import 'package:hala_chat/ui/Add_room/add_room.dart';
import 'package:hala_chat/ui/home/home_screen.dart';
import 'package:hala_chat/ui/introduction_screen/introduction_screen.dart';
import 'package:hala_chat/ui/login/login_screen.dart';
import 'package:hala_chat/ui/register/register_screen.dart';
import 'package:provider/provider.dart';

import 'core/utils/app_routes.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
  );
  void configLoading() {
    EasyLoading.instance
      ..loadingStyle = EasyLoadingStyle.custom
      ..backgroundColor = Colors.black
      ..indicatorColor = const Color(0xFF448976)
      ..textColor = const Color(0xFF448976)
      ..maskColor = Colors.black.withOpacity(0.6)
      ..indicatorType = EasyLoadingIndicatorType.wave
      ..userInteractions = false
      ..dismissOnTap = false;
  }
  runApp(ChangeNotifierProvider(

      create: ( context) => UserProvider(),
      child: const MyApp()));
  configLoading();

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var userProvider= Provider.of<UserProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (context, child) {
        return MaterialApp(
          builder: EasyLoading.init(),
          debugShowCheckedModeBanner: false,
          initialRoute:userProvider.firebaseUser==null ?
          AppRoutes.introductionRoute
              :AppRoutes.homeRoute,

          routes: {
            AppRoutes.registerRoute: (context) => RegisterScreen(),
            AppRoutes.loginRoute: (context) => LoginScreen(),
            AppRoutes.introductionRoute: (context) => IntroductionScreen(),
            AppRoutes.homeRoute: (context) => HomeScreen(),
            AppRoutes.addRoomRoute: (context) => AddRoom(),


          },
        );
      },

    );
  }
}



