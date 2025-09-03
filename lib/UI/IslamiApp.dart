import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../confg/ThemeingSystem/ThemeManger.dart';
import '../core/resources/routesManger/RoutesManager.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool? seenOnBoarding = prefs.getBool('onBoardingSeen');
  runApp(QuranApp(seenOnBoarding: seenOnBoarding ?? false));
}

class QuranApp extends StatelessWidget {
  final bool seenOnBoarding;
  const QuranApp({super.key, required this.seenOnBoarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 862),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: RoutesManager.routes,
          initialRoute: seenOnBoarding
              ? RoutesManager.mainLayout
              : RoutesManager.onBoardingRoute,
          theme: ThemeManger.Light,
          darkTheme: ThemeManger.Dark,
          themeMode: ThemeMode.system,
        );
      },
    );
  }
}
