import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/sura_details_screen/verse_widget.dart';

import '../core/resources/colors_manager.dart';
import '../models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
   SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();

}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  bool isLoaded = false;
  List<String> suraContent = [ ];


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!isLoaded) {
      final SuraModel sura =
      ModalRoute
          .of(context)!
          .settings
          .arguments as SuraModel;
      loadSuraContent(sura.suraNum);
      isLoaded = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final SuraModel sura =
    ModalRoute
        .of(context)!
        .settings
        .arguments as SuraModel;
    return Scaffold(
      appBar: AppBar(title: Text(sura.suraNameEn)),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/quran_details_left.png"),
                  Text(
                    sura.suraNameAr,
                    style: TextStyle(
                      color: ColorsManager.gold,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Image.asset("assets/images/quran_details_right.png"),
                ],
              ),
            ],
          ),
          Expanded(
            child: suraContent.isEmpty ? Center(
              child: CircularProgressIndicator(color: ColorsManager.gold,),) :
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                separatorBuilder: (context,index)=>SizedBox(height: 12,),
                itemBuilder:(context,index)=>VerseWidget(verse: verses[index]) ,itemCount: suraContent.length,
               )
            ),
          ),


          const SizedBox(height: 24),

        ],
      ),


    );
  }

  void loadSuraContent(int index) async {
    String filePath = "assets/files/suras/$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    verses = fileContent.trim().split("\n");
    await Future.delayed(Duration(seconds: 1));
    for(int i=0;i<verses.length;i++){
      verses[i]+="[${i+1}]";
    }
    suraContent=verses;
    setState(() {

    });
  }
}