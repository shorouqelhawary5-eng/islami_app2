import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/feature/home/sebha_tab/provider/sebha_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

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
                    child: Consumer<SebhaProvider>(
                      builder: (context, provider, child) {
                        return InkWell(
                          onTap: () {
                            provider.incrementCounter();
                          },
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              Positioned(
                                top: 8.w, // 👈 كل ما تزودي الرقم الرأس تنزل
                                child: Image.asset(
                                  ImageManager.sebhaHeader,
                                  width: 73.w,
                                  height: 86.w,
                                ),
                              ),
                              Positioned(
                                top: 75.w,
                                width: 379.w,
                                height: 381.w,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    AnimatedRotation(
                                      turns: provider.angle / 360,
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      child: Image.asset(
                                        ImageManager.sebhaBody,
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          provider.tasbeehs[provider
                                              .currentTasbeehIndex],
                                          style: textStyle,
                                        ),
                                        SizedBox(height: 16.h),
                                        Text(
                                          '${provider.counter}',
                                          style: textStyle,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
