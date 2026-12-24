import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/quran_tab/widget/most_recently_list.dart';
import 'package:islami_app/feature/home/quran_tab/widget/sura_list_item.dart';
import 'package:islami_app/feature/home/quran_tab/widget/sura_search_field%20.dart';
import 'package:material_ui/material_ui.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 20.w, left: 20.w, top: 30.h),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageManager.imageHeader),

                const SuraSearchField(),
                SizedBox(height: 20.h),

                const Text(
                  "Most Recently",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.white,
                  ),
                ),

                SizedBox(height: 10.h),
                SizedBox(
                  height: 150.h,
                  child: ListView.separated(
                    itemCount: 5,

                    itemBuilder: (context, index) => MostRecentlyList(),
                    separatorBuilder: (context, index) => SizedBox(width: 10.w),
                    scrollDirection: Axis.horizontal,
                  ),
                ),

                Text(
                  "Sura List",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.white,
                  ),
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),

          SliverList.separated(
            itemBuilder: (context, index) => SuraListItem(),
            separatorBuilder: (context, index) =>
                Divider(color: ColorsManager.white, thickness: 1.h),
          ),
        ],
      ),

      //       ListView.separated(
      //         shrinkWrap: true,
      //         itemCount: 114,
      //         itemBuilder: (context, index) => SuraListItem(),
      //         separatorBuilder: (context, index) =>
      //             Divider(color: ColorsManager.white, thickness: 1.h),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
