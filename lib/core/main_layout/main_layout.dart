import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/main_layout/taps/Hadith_tab/Hadith_tab.dart';
import 'package:islami/core/main_layout/taps/quran_tab/quran_tab.dart';
import 'package:islami/core/main_layout/taps/radio_tab/radio_tab.dart';
import 'package:islami/core/main_layout/taps/sibha_tab/sibha_tab.dart';
import 'package:islami/core/main_layout/taps/time_tab/time_tab.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  final List<Widget> tabs = const [
    QuranTab(),
    HadithTab(),
    SibhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/quran_tab_bk.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        body: tabs[selectedIndex],
        backgroundColor: ColorsManager.black.withOpacity(0.5),
        bottomNavigationBar: buildBottomBar(),
      ),
    );
  }

  Widget buildIconWidget(String imageName, {required bool isSelected}) {
    return isSelected
        ? Container( padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(66),
        color: ColorsManager.black.withOpacity(0.6),
      ),
      child: ImageIcon(
        AssetImage("assets/images/$imageName"),
        color: ColorsManager.white,
      ),

    ) : ImageIcon(
      AssetImage("assets/images/$imageName"),
      color: ColorsManager.black,
    );

  }

  Widget buildBottomBar() {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: _onTap,
      items: [
        BottomNavigationBarItem(
          icon: buildIconWidget(
            "un_selected_quran.png",
            isSelected: selectedIndex == 0,
          ),
          label: "Quran",
        ),
        BottomNavigationBarItem(
          icon: buildIconWidget(
            "un_selected_hadith.png",
            isSelected: selectedIndex == 1,
          ),
          label: "Hadith",
        ),
        BottomNavigationBarItem(
          icon: buildIconWidget(
            "sibha.png",
            isSelected: selectedIndex == 2,
          ),
          label: "Sibha",
        ),
        BottomNavigationBarItem(
          icon: buildIconWidget(
            "radio.png",
            isSelected: selectedIndex == 3,
          ),
          label: "Radio",
        ),
        BottomNavigationBarItem(
          icon: buildIconWidget(
            "time.png",
            isSelected: selectedIndex == 4,
          ),
          label: "Time",
        ),
      ],
    );
  }

  void _onTap(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }
}
