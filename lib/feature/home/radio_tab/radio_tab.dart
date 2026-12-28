import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/radio_tab_consumer.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/reciters_tab_consumer.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/switch_tab.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Image.asset(ImageManager.radioBackground),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageManager.imageHeader),

                const SwitchTab(),

                SizedBox(height: 16.h),

                Consumer<RadioProvider>(
                  builder: (context, provider, child) {
                    switch (provider.getSelectedTab) {
                      case RadioTabState.radio:
                        return const RadioTabConsumer();

                      case RadioTabState.reciters:
                        return const RecitersTabConsumer();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
