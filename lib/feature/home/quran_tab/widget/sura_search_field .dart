// ignore: file_names
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:material_ui/material_ui.dart';

class SuraSearchField extends StatelessWidget {
  const SuraSearchField({super.key, this.onChanged});

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorsManager.gold, width: 1),
      ),
      child: TextField(
        onChanged: onChanged,
        cursorColor: ColorsManager.gold,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          hintText: 'Sura Name',
          hintStyle: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(12),
            child: Image.asset(
              'assets/images/quran_icon_gold.png',
              width: 28.w,
              height: 28.w,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
