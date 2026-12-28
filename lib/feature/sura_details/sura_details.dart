import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/models/sura_model/sura_model.dart';
import 'package:material_ui/material_ui.dart';

class SuraDetails extends StatelessWidget {
  const SuraDetails({super.key, required this.sura});
  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorsManager.gold,
            size: 24.sp,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,
        title: Text(
          sura.suraNameEn,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: ColorsManager.gold,
          ),
        ),
      ),

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(ImageManager.imgLeftCorner),
              Text(
                sura.suraNameAr,
                style: TextStyle(
                  color: ColorsManager.gold,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Image.asset(ImageManager.imgRightCorner),
            ],
          ),

          SizedBox(height: 20.h),
          Expanded(
            child: FutureBuilder<List<String>>(
              future: getSuraVerses(sura.index),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text("${snapshot.error}");
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                List<String> verses = snapshot.data!;

                return ListView.separated(
                  itemCount: verses.length,
                  separatorBuilder: (context, i) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 12.w),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE2BE7F)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "${verses[i].trim()} [${i + 1}]",
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          color: Color(0xFFE2BE7F),
                          fontSize: 20,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          Image.asset(ImageManager.imgBottomDecoration),
        ],
      ),
    );
  }

  Future<List<String>> getSuraVerses(int index) async {
    String content = await rootBundle.loadString('assets/suras/$index.txt');
    return content.trim().split('\n');
  }
}
