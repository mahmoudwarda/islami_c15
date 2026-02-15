import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/routes_manager/routes_manger.dart';
import 'package:islami/models/sura_model.dart';

class QuranItem extends StatelessWidget {
    QuranItem({super.key,required this.suraModel,required this.index});
   SuraModel suraModel;
   int index;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        Navigator.pushNamed(context,RoutesManger.suraDetailsScreen,arguments: suraModel);
      },
      child: Row(
        children: [
           Stack(
             alignment: Alignment.center,
             children: [
               Image.asset("assets/images/sura_num.png"),
               Text("${index+1}",style: TextStyle(color: ColorsManager.white,fontSize: 14,fontWeight: FontWeight.bold),),

             ],
           ),
          SizedBox(width: 16,),

          Column(
            children: [
              Text(suraModel.suraNameEn,style: TextStyle(color: ColorsManager.white,fontSize: 16,),),
              SizedBox(height: 8,),
              Text(suraModel.suraNumOfVerses,style: TextStyle(color: ColorsManager.white,fontSize: 16,),),

            ],
          ),
          Spacer(),
          Text(suraModel.suraNameAr,style: TextStyle(color: ColorsManager.white,fontSize: 16,),),


        ],
      ),
    );
  }
}
