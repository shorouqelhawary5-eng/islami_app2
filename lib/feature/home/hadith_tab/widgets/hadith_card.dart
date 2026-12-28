import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/feature/hadith_details/hadith_details.dart';
import 'package:islami_app/models/hadith_model/hadith_model.dart';
import 'package:material_ui/material_ui.dart';

class HadithCard extends StatefulWidget {
  final int index;

  const HadithCard({super.key, required this.index});

  @override
  State<HadithCard> createState() => _HadithCardState();
}

class _HadithCardState extends State<HadithCard> {
  late final Future<Hadith> hadith;

  @override
  void initState() {
    super.initState();
    hadith = Hadith.load(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final data = await hadith;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HadithDetails(hadith: data)),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 2.5.w),
        padding: EdgeInsets.only(top: 10.h, right: 10.w, left: 10.w),
        decoration: BoxDecoration(
          color: ColorsManager.gold,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: FutureBuilder<Hadith>(
          future: hadith,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData) {
              return const Center(child: Text('No data available'));
            }

            final data = snapshot.data!;

            return Column(
              children: [
                Row(
                  children: [
                    Image.asset(ImageManager.leftCornerBlack),
                    Expanded(
                      child: Text(
                        data.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Image.asset(ImageManager.rightCornerBlack),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HadithDetails(hadith: data),
                          ),
                        );
                      },
                      child: Text(
                        data.body,
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    ),
                  ),
                ),
                Image.asset(ImageManager.mosque),
              ],
            );
          },
        ),
      ),
    );
  }
}
