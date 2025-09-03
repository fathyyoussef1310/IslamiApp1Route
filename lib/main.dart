import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'UI/IslamiApp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final bool seenOnBoarding = prefs.getBool('onBoardingSeen') ?? false;

  runApp(QuranApp(seenOnBoarding: seenOnBoarding));
}
