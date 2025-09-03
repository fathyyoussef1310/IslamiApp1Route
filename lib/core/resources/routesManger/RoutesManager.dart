import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../SuraDetailsScreen/QuranDetailsScreen.dart';
import '../../../UI/mainLayout/LayoutScreen.dart';
import '../../../onboarding/onboarding.dart';

class RoutesManager {
  static const String splashRoute = '/splash';
  static const String onBoardingRoute = '/onBoarding';
  static const String mainLayout = '/mainLayout';
  static const String quranDetails = '/quranDetails';

  static Map<String, WidgetBuilder> routes = {
    mainLayout : (context)=> Layoutscreen(),
    quranDetails : (context)=>Qurandetailsscreen(),
    onBoardingRoute : (context)=>OnBoardingScreen(),
  };

}