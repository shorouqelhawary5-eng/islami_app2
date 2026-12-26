import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:material_ui/material_ui.dart';

enum RadioTabState { radio, reciters }

class RadioProvider extends ChangeNotifier {
  RadioTabState _selectedTab = RadioTabState.radio;

  RadioTabState get getSelectedTab => _selectedTab;

  void getSelectTab(RadioTabState tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  TextStyle getTextStyle(RadioTabState tab) {
    return TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w700,
      color: _selectedTab == tab ? ColorsManager.black : ColorsManager.white,
    );
  }
}
