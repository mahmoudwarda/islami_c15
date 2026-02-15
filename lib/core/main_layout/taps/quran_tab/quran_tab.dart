import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/main_layout/taps/quran_tab/widget/most_recent_item.dart';
import 'package:islami/core/main_layout/taps/quran_tab/widget/quran_item.dart';

import '../../../../models/sura_model.dart';
import '../../../resources/colors_manager.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            Center(
              child: Image.asset("assets/images/quran_tab_logo.png"),
            ),

            SizedBox(height: 16.h),

            TextField(
              decoration: InputDecoration(
                prefixIcon: ImageIcon(
                  AssetImage("assets/images/quran_feild.png"),
                  color: ColorsManager.gold,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: ColorsManager.gold),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: ColorsManager.gold),
                ),
                labelText: "Sura Name",
                labelStyle: TextStyle(
                  color: ColorsManager.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 20.h),

            SizedBox(
              height: 150.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12.w),
                    child: MostRecentItem(),
                  );
                },
              ),
            ),

            SizedBox(height: 20.h),

            Text(
              "Suras List",
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: ColorsManager.white, fontSize: 20),
            ),


            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 114,
              separatorBuilder: (context, index) =>
                  Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.symmetric(vertical: 10, horizontal: 64),
                color: ColorsManager.white,
              ),
              itemBuilder: (context, index) {
                return QuranItem(
                  suraModel: SuraModel.suras[index],
                  index: index,
                );
              },
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
