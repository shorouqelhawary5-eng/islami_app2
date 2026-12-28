import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/feature/home/hadith_tab/widgets/hadith_card.dart';
import 'package:material_ui/material_ui.dart';

class HadithTab extends StatefulWidget {
  const HadithTab({super.key});

  @override
  State<HadithTab> createState() => _HadithTabState();
}

class _HadithTabState extends State<HadithTab> {
  int count = 0;

  @override
  void initState() {
    super.initState();
    countHadiths();
  }

  Future<void> countHadiths() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    final total = manifest
        .listAssets()
        .where((path) => path.startsWith('assets/hadeeth/'))
        .length;

    if (!mounted) return;
    setState(() {
      count = total;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: REdgeInsets.only(top: 20, bottom: 10),
        child: Column(
          children: [
            Image.asset(ImageManager.imageHeader),
            SizedBox(height: 20.h),
            Expanded(
              child: count == 0
                  ? const Center(child: CircularProgressIndicator())
                  : CarouselSlider.builder(
                      options: CarouselOptions(
                        height: double.infinity,
                        viewportFraction: 0.78,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.2,
                      ),
                      itemCount: count,
                      itemBuilder: (context, index, realIndex) =>
                          HadithCard(index: index + 1),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
