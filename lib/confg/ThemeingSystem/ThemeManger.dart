import 'package:flutter/material.dart';

import '../../core/resources/routesManger/Colors_Manger.dart';


class ThemeManger{
  static ThemeData Dark=ThemeData(
    scaffoldBackgroundColor: ColorsManagerr.black,
    bottomNavigationBarTheme:BottomNavigationBarThemeData(
        backgroundColor: ColorsManagerr.gold,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorsManagerr.offWhite,
        unselectedItemColor: ColorsManagerr.black,
    ) ,
    textTheme: TextTheme(
      labelSmall:  TextStyle(color: ColorsManagerr.white,fontSize: 30,fontWeight: FontWeight.bold,),

    )
  );
  static ThemeData Light =ThemeData();

}