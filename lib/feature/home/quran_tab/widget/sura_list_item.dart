import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/sura_details/sura_details.dart';
import 'package:islami_app/models/sura_model/sura_model.dart';
import 'package:material_ui/material_ui.dart';

class SuraListItem extends StatelessWidget {
  const SuraListItem({super.key, required this.sura});
  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SuraDetails(sura: sura)),
        );
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(ImageManager.imageSuraNumberFrame),
              Text(
                sura.index.toString(),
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
                sura.suraNameEn,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorsManager.white,
                ),
              ),
              SizedBox(height: 4.h),

              Text(
                "verses ${sura.verse}",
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
            sura.suraNameAr,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: ColorsManager.white,
            ),
          ),
        ],
      ),
    );
  }
}
