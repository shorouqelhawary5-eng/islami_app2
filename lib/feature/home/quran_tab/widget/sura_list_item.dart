import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';

class SuraListItem extends StatelessWidget {
  const SuraListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(ImageManager.imageSuraNumberFrame),
            Text(
              "1",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: ColorsManager.white,
              ),
            ),
          ],
        ),
        SizedBox(width: 24.w),
        Column(
          children: [
            Text(
              "Al-Fatiha",
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: ColorsManager.white,
              ),
            ),
            SizedBox(height: 4.h),

            Text(
              "verses 7",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: ColorsManager.white,
              ),
            ),
          ],
        ),
        Spacer(),

        Text(
          "الفاتحة",
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: ColorsManager.white,
          ),
        ),
      ],
    );
  }
}
