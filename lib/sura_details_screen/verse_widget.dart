import 'package:flutter/cupertino.dart';
import 'package:islami/core/resources/colors_manager.dart';

class VerseWidget extends StatelessWidget {
   VerseWidget({super.key,required this.verse });
String verse;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 12),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: ColorsManager.gold.withOpacity(0.8),
      ),
      child: Text(verse,textDirection: TextDirection.rtl,textAlign: TextAlign.center,style: TextStyle(color: ColorsManager.black,fontSize: 24,fontWeight: FontWeight.w500 ,),),
    );
  }
}
