import 'package:flutter/material.dart';
import '../Models/suraModel.dart';
import '../core/resources/routesManger/Colors_Manger.dart';
import '../core/resources/routesManger/imagesManger.dart';
class MostRecentItem extends StatelessWidget {
  // SuraModel suraModel;
  MostRecentItem({super.key, });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: ColorsMang.gold,
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "الفاتحه",style:  TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: ColorsMang.black,
                  ),
                ),
                Text(
                  "Al_Fathia",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: ColorsMang.black,
                  ),
                ),
                Text(
                  "${"7"} Verses",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: ColorsMang.black,
                  ),
                ),
              ],
            ),
            Image.asset(
              ImagesManger.MostRecent,
              width: 120,
              height: 100,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
