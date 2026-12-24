import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';

class MostRecentlyList extends StatelessWidget {
  const MostRecentlyList({super.key});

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
            children: [
              Text(
                "Al-Fatiha",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
              Text(
                "الفاتحة",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
              Text(
                "Al-Fatiha",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.black,
                ),
              ),
            ],
          ),

          Image.asset(ImageManager.imageMostRecent),
        ],
      ),
    );
  }
}
