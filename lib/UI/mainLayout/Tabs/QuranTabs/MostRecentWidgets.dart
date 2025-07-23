import 'package:flutter/material.dart';
import '../../../../Models/suraModel.dart';
import '../../../../MostRecentItems/MostRecentItems.dart';
import '../../../../core/resources/routesManger/Colors_Manger.dart';
class MostRecentWidgets extends StatelessWidget {
   MostRecentWidgets({super.key,});
   // SuraModel suramodel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        const Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Most Recent",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.left,
          ),
        ),
        SizedBox(height: 3),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.19,
          width: MediaQuery.of(context).size.width * 0.99,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) =>MostRecentItem(),
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemCount: 6,
          ),
        ),
        SizedBox(height: 10),
        Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            "Suras List",
            style: TextStyle(
              color: ColorsMang.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
