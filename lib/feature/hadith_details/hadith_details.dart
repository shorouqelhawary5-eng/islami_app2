import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/models/hadith_model/hadith_model.dart';
import 'package:material_ui/material_ui.dart';

class HadithDetails extends StatelessWidget {
  const HadithDetails({super.key, required this.hadith});

  final Hadith hadith;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorsManager.gold,
            size: 24.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Hadith ${hadith.index}',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: ColorsManager.gold,
          ),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Image.asset(ImageManager.imgLeftCorner),
              Expanded(
                child: Text(
                  hadith.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ColorsManager.gold,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Image.asset(ImageManager.imgRightCorner),
            ],
          ),
          SizedBox(height: 20.h),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                hadith.body,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: ColorsManager.gold,
                  fontSize: 20.sp,
                  height: 1.8, // مسافة مريحة بين السطور
                ),
              ),
            ),
          ),
          Image.asset(ImageManager.imgBottomDecoration),
        ],
      ),
    );
  }
}
