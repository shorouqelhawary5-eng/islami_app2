import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/models/sura_model/sura_model.dart';

class MostRecentlyList extends StatelessWidget {
  const MostRecentlyList({super.key, required this.sura});

  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                sura.suraNameEn,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
              Text(
                sura.suraNameAr,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
              Text(
                '${sura.verse} Verses',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
            ],
          ),
          SizedBox(width: 10.w),
          Image.asset(ImageManager.imageMostRecent),
        ],
      ),
    );
  }
}
