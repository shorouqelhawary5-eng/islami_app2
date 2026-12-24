import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/core/prefs_manager/prefs_manager.dart';
import 'package:islami_app/feature/home/quran_tab/widget/most_recently_list.dart';
import 'package:islami_app/feature/home/quran_tab/widget/sura_list_item.dart';
import 'package:islami_app/feature/home/quran_tab/widget/sura_search_field%20.dart';
import 'package:islami_app/models/sura_model/sura_model.dart';
import 'package:material_ui/material_ui.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredSurasList = SuraModel.surasList;

  @override
  Widget build(BuildContext context) {
    final recent = PrefsManager.getRecent();

    return Padding(
      padding: EdgeInsets.only(right: 20.w, left: 20.w, top: 30.h),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageManager.imageHeader),

                SuraSearchField(onChanged: filterSuras),

                SizedBox(height: 20.h),
                if (recent.isNotEmpty) ...[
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
                      scrollDirection: Axis.horizontal,
                      itemCount: recent.length,
                      itemBuilder: (context, index) {
                        final sura = SuraModel.surasList[recent[index] - 1];
                        return InkWell(
                          onTap: () => onSuraTap(sura),
                          child: MostRecentlyList(sura: sura),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(width: 10.w),
                    ),
                  ),
                  SizedBox(height: 15.h),
                ],
                const Text(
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
            itemCount: filteredSurasList.length,
            itemBuilder: (context, index) {
              final sura = filteredSurasList[index];
              return InkWell(
                onTap: () => onSuraTap(sura),
                child: SuraListItem(sura: sura),
              );
            },
            separatorBuilder: (context, index) =>
                Divider(color: ColorsManager.white, thickness: 1.h),
          ),
        ],
      ),
    );
  }

  Future<void> onSuraTap(SuraModel sura) async {
    await PrefsManager.addRecent(sura.index);
    if (!mounted) return;
    setState(() {});
  }

  String normalize(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll(RegExp('[\u064B-\u0652]'), '')
        .replaceAll(RegExp('[أإآ]'), 'ا')
        .replaceAll('ة', 'ه');
  }

  void filterSuras(String searchKey) {
    final query = normalize(searchKey);
    setState(() {
      filteredSurasList = SuraModel.surasList
          .where(
            (sura) =>
                normalize(sura.suraNameEn).contains(query) ||
                normalize(sura.suraNameAr).contains(query),
          )
          .toList();
    });
  }
}

// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:islami_app/core/assets_manager.dart';
// import 'package:islami_app/core/colors_manager.dart';
// import 'package:islami_app/feature/home/quran_tab/widget/most_recently_list.dart';
// import 'package:islami_app/feature/home/quran_tab/widget/sura_list_item.dart';
// import 'package:islami_app/feature/home/quran_tab/widget/sura_search_field%20.dart';
// import 'package:islami_app/models/sura_model/sura_model.dart';
// import 'package:material_ui/material_ui.dart';

// class QuranTab extends StatefulWidget {
//   const QuranTab({super.key});

//   @override
//   State<QuranTab> createState() => _QuranTabState();
// }

// class _QuranTabState extends State<QuranTab> {
//   List<SuraModel> filteredSurasList = SuraModel.surasList;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(right: 20.w, left: 20.w, top: 30.h),
//       child: CustomScrollView(
//         slivers: [
//           SliverToBoxAdapter(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Image.asset(ImageManager.imageHeader),
//                 SuraSearchField(
//                   onChanged: (searchKey) {
//                     fillteredSurasList(searchKey);
//                   },
//                 ),
//                 SizedBox(height: 20.h),

//                 const Text(
//                   "Most Recently",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: ColorsManager.white,
//                   ),
//                 ),

//                 SizedBox(height: 10.h),
//                 SizedBox(
//                   height: 150.h,
//                   child: ListView.separated(
//                     itemCount: 5,

//                     itemBuilder: (context, index) => MostRecentlyList(),
//                     separatorBuilder: (context, index) => SizedBox(width: 10.w),
//                     scrollDirection: Axis.horizontal,
//                   ),
//                 ),
//                 SizedBox(height: 15.h),

//                 Text(
//                   "Sura List",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: ColorsManager.white,
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//               ],
//             ),
//           ),

//           SliverList.separated(
//             itemCount: filteredSurasList.length,
//             itemBuilder: (context, index) =>
//                 SuraListItem(sura: filteredSurasList[index]),
//             separatorBuilder: (context, index) =>
//                 Divider(color: ColorsManager.white, thickness: 1.h),
//           ),
//         ],
//       ),
//     );
//   }

//   void fillteredSurasList(String searchKey) {
//     setState(() {});
//     filteredSurasList = SuraModel.surasList
//         .where(
//           (sura) =>
//               sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase()) ||
//               sura.suraNameAr.contains(searchKey),
//         )
//         .toList();
//   }
// }
