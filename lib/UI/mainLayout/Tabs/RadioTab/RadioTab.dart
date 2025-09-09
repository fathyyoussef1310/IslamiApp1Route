import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islamiiapp/core/resources/routesManger/Colors_Manger.dart';
import 'package:islamiiapp/core/resources/routesManger/imagesManger.dart';

class Radiotab extends StatefulWidget {
  @override
  State<Radiotab> createState() => _RadiotabState();
}

class _RadiotabState extends State<Radiotab> {
  bool isRadioSelected = true;

  final List<String> radios = [
    "Ibrahim Al-Akdar",
    "Al-Qaria Yassen",
    "Ahmed Al-trabulsi",
    "Addokali Mohammad Alalim",
  ];

  final List<String> reciters = [
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManagerr.black,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(
              ImagesManger.IslamiLogoAppBar,
              width: double.infinity,
              fit: BoxFit.cover,
              height: 150.h,
            ),
            SizedBox(height: 16.h),
            Container(
              margin: REdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: ColorsManagerr.offWhite,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isRadioSelected = true;
                        });
                      },
                      child: Container(
                        padding: REdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isRadioSelected ? ColorsManagerr.gold : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text("Radio",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: isRadioSelected ? ColorsManagerr.black : Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isRadioSelected = false;
                        });
                      },
                      child: Container(
                        padding: REdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: !isRadioSelected ? ColorsManagerr.gold : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            "Reciters",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: !isRadioSelected ? ColorsManagerr.black : Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: ListView.builder(
                itemCount: isRadioSelected ? radios.length : reciters.length,
                itemBuilder: (context, index) {
                  String title =
                  isRadioSelected ? "Radio ${radios[index]}" : reciters[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 20),
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 20),
                    decoration: BoxDecoration(
                      color: ColorsManagerr.gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Icon(Icons.play_arrow, color: Colors.black, size: 28),
                            Icon(Icons.volume_up, color: Colors.black, size: 28),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
