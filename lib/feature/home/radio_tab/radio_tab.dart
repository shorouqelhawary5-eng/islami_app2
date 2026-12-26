import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/switch_tab.dart';
import 'package:material_ui/material_ui.dart';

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
            children: [Image.asset(ImageManager.imageHeader), SwitchTab()],
          ),
        ),
      ],
    );
  }
}
