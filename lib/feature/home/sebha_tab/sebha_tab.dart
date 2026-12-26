import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:material_ui/material_ui.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: 36.sp,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(ImageManager.sebhaBackground, fit: BoxFit.cover),
        SafeArea(
          child: Column(
            children: [
              Image.asset(ImageManager.imageHeader),
              SizedBox(height: 16.h),
              Text(
                'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: textStyle,
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: 379.w,
                    height: 456.w,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Positioned(
                          top: 75.w,
                          width: 379.w,
                          height: 381.w,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(ImageManager.sebhaBody),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('سبحان الله', style: textStyle),
                                  SizedBox(height: 16.h),
                                  Text('30', style: textStyle),
                                ],
                              ),
                            ],
                          ),
                        ),

                        Image.asset(
                          ImageManager.sebhaHeader,
                          width: 73.w,
                          height: 86.w,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
