import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/models/radio_models/reciters_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RecitersCard extends StatelessWidget {
  const new({super.key, required this.reciter});
  final Reciters? reciter;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Stack(
        alignment: AlignmentGeometry.bottomCenter,
        children: [
          Image.asset(
            ImageManager.mosque,
            color: ColorsManager.black.withValues(alpha: .4),
            fit: BoxFit.fitWidth,
            width: double.infinity,
          ),

          Padding(
            padding: EdgeInsets.all(13.h),
            child: Column(
              children: [
                Text(
                  reciter?.name ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20.h),

                Consumer<RadioProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      mainAxisAlignment: .center,

                      children: [
                        IconButton(
                          onPressed: () {
                            if (reciter != null) provider.previosSura(reciter!);
                          },
                          icon: Icon(
                            Icons.skip_previous_rounded,
                            color: ColorsManager.black,
                            size: 56,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (reciter != null)
                              provider.playReciters(reciter!);
                          },
                          icon: Icon(
                            provider.selectedReciters == reciter
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: ColorsManager.black,
                            size: 45,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (reciter != null) provider.nextSura(reciter!);
                          },
                          icon: Icon(
                            Icons.skip_next_rounded,
                            color: ColorsManager.black,
                            size: 56,
                          ),
                        ),
                      ],
                    );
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
