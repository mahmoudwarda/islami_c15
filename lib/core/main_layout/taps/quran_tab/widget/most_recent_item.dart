import 'package:flutter/cupertino.dart';
import 'package:islami/core/resources/colors_manager.dart';

class MostRecentItem extends StatelessWidget {
  const MostRecentItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: ColorsManager.gold,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              SizedBox(height: 12,),
              Text(
                "Al-Anbiya",
                style: TextStyle(
                  color: ColorsManager.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15,),
              Text(
                "الأنبياء",
                style: TextStyle(
                  color: ColorsManager.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4,),
              Text(
                "112 Verses ",
                style: TextStyle(
                  color: ColorsManager.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Image.asset("assets/images/most_recent.png"),
        ],
      ),
    );
  }
}
