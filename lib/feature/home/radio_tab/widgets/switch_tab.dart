import 'package:animated_toggle_switch/animated_toggle_switch.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SwitchTab extends StatelessWidget {
  const SwitchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedToggleSwitch<RadioTabState>.size(
      textDirection: TextDirection.ltr,
      current: context.watch<RadioProvider>().getSelectedTab,
      values: RadioTabState.values,
      iconOpacity: 1,
      indicatorSize: Size(
        MediaQuery.sizeOf(context).width * .5,
        double.infinity,
      ),
      iconList: [
        Text(
          "Radio",
          style: context.read<RadioProvider>().getTextStyle(
            RadioTabState.radio,
          ),
        ),
        Text(
          "Reciters",
          style: context.read<RadioProvider>().getTextStyle(
            RadioTabState.reciters,
          ),
        ),
      ],
      borderWidth: 0,
      iconAnimationType: AnimationType.onHover,
      style: ToggleStyle(
        borderColor: Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        backgroundColor: ColorsManager.black.withValues(alpha: .7),
        indicatorColor: ColorsManager.gold,
      ),

      onChanged: (i) => context.read<RadioProvider>().getSelectTab(i),
    );
  }
}
