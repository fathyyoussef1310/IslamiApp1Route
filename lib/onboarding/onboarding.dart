import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:islamiiapp/core/resources/routesManger/Colors_Manger.dart';
import '../core/resources/routesManger/RoutesManager.dart';

class OnBoardingScreen extends StatefulWidget {
  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late List<PageViewModel> pages;

  final TextStyle titleStyle = TextStyle(
    color: ColorsManagerr.gold,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  final TextStyle bodyStyle = TextStyle(
    fontSize: 19,
    color: ColorsManagerr.gold,
    fontWeight: FontWeight.w600,
  );

  final PageDecoration pageDecoration = PageDecoration(
    pageColor: ColorsManagerr.black,
    titleTextStyle: TextStyle(
      color: ColorsManagerr.gold,
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
    bodyTextStyle: TextStyle(
      fontSize: 19,
      color: ColorsManagerr.gold,
      fontWeight: FontWeight.w600,
    ),
    imagePadding: EdgeInsets.zero,
    contentMargin: EdgeInsets.all(20),
  );

  @override
  void initState() {
    super.initState();

    pages = [
      PageViewModel(
        title: "Welcome To Islamic App",
        body: "",
        image: _buildImage('firstTonBoarding.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: "We Are Very Excited To Have You In Our Community",
        body: "",
        image: _buildImage('secondislonbord.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: "Reading the Quran",
        body: "Read, and your Lord is the Most Generous",
        image: _buildImage('ThirdOnBording.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: "Bearish",
        body: "Praise the name of your Lord, the Most High",
        image: _buildImage('fourtonboarding.png'),
        decoration: pageDecoration,
      ),
    ];
  }

  Widget _buildImage(String assetName) {
    return Image.asset('assets/images/$assetName', alignment: Alignment.center,);
  }

  Future<void> _finishOnBoarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onBoardingSeen', true);
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: ColorsManagerr.black,
      pages: pages,
      next: Text(
        "Next",
        style: TextStyle(
          color: ColorsManagerr.gold,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      done: Text("Finish", style: TextStyle(color: ColorsManagerr.gold, fontSize: 16, fontWeight: FontWeight.w500,),),
      showSkipButton: true,
      skip: Text(
        "Skip",
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 18,
          color: Colors.red,
        ),
      ),
      back: Text(
        "Back",
        style: TextStyle(
          color: ColorsManagerr.gold,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      showBackButton: true,
      onDone: _finishOnBoarding,
      onSkip: _finishOnBoarding,
      curve: Curves.fastLinearToSlowEaseIn,
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(12.0, 12.0),
        activeColor: ColorsManagerr.gold,
        color: Colors.grey,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.0),
        ),
      ),
    );
  }
}
