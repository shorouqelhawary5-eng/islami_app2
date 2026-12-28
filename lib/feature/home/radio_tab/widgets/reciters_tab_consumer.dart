import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/feature/home/radio_tab/widgets/reciters_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RecitersTabConsumer extends StatelessWidget {
  const RecitersTabConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RadioProvider>(
      builder: (context, provider, child) {
        switch (provider.recitersState) {
          case RecitersState.initial:
            return const SizedBox.shrink();
          case RecitersState.loading:
            return const Expanded(
              child: Center(
                child: CircularProgressIndicator(color: ColorsManager.gold),
              ),
            );
          case RecitersState.success:
            return Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return RecitersCard(reciter: provider.reciters![index]);
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 16.h);
                },
                itemCount: provider.reciters?.length ?? 0,
              ),
            );
          case RecitersState.failure:
            return Expanded(
              child: Center(
                child: Text(
                  "Faild to load reciters",
                  style: TextStyle(color: ColorsManager.white, fontSize: 16.sp),
                ),
              ),
            );
        }
      },
    );
  }
}
