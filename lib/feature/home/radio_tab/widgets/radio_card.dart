import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/home/radio_tab/provider/radio_provider.dart';
import 'package:islami_app/models/radio_models/radio_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RadioCard extends StatelessWidget {
  final Radios? radio;
  const RadioCard({super.key, required this.radio});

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
            padding: const EdgeInsets.all(13),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  radio?.name ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30.h),
                Consumer<RadioProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: 50),

                        IconButton(
                          onPressed: () {
                            if (radio != null) provider.playRadio(radio!);
                          },
                          icon: Icon(
                            provider.selectsRadio == radio
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: ColorsManager.black,
                            size: 45,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (radio != null) provider.changeVolume(radio!);
                          },
                          icon: Icon(
                            provider.selectedRadioForVolume == radio
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: ColorsManager.black,
                            size: 35,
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
