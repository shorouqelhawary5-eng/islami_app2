import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/switch_tab.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(ImageManager.radioBackground),
        Padding(
          padding: REdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImageManager.imageHeader),

              const SwitchTab(),

              Consumer<RadioProvider>(
                builder: (context, provider, child) {
                  switch (provider.radioState) {
                    case RadioState.initial:
                      return const SizedBox.shrink();
                    case RadioState.loading:
                      return const Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.gold,
                          ),
                        ),
                      );
                    case RadioState.success:
                      return Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return Container(
                              padding: EdgeInsets.all(16),
                              color: ColorsManager.gold,
                            );
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 16.h),
                          itemCount: provider.radios?.length ?? 0,
                        ),
                      );
                    case RadioState.failure:
                      return Expanded(
                        child: Center(
                          child: Text(
                            "Faild to load Radios",
                            style: TextStyle(
                              color: ColorsManager.white,
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
