import 'dart:developer';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/apis/api_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/models/radio_models/radio_model.dart';
import 'package:islami_app/models/radio_models/reciters_model.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

enum RadioTabState { radio, reciters }

enum RadioState { initial, loading, success, failure }

enum RecitersState { initial, loading, success, failure }

class RadioProvider extends ChangeNotifier {
  RadioTabState _selectedTab = RadioTabState.radio;

  RadioTabState get getSelectedTab => _selectedTab;

  final AudioPlayer _player = AudioPlayer();
  bool _isDisposed = false;

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  RadioProvider() {
    getRadios();
    getReciters();
  }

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

  List<Radios?>? radios = [];
  RadioState radioState = RadioState.initial;
  Future<void> getRadios() async {
    radioState = RadioState.loading;
    notifyListeners();
    try {
      final result = await ApiManager.getRadio();
      radios = result.radios;
      radioState = RadioState.success;
      notifyListeners();
    } catch (expection) {
      log(expection.toString());
      radioState = RadioState.failure;
      notifyListeners();
    }
  }

  List<Reciters?>? reciters = [];
  RecitersState recitersState = RecitersState.initial;
  Future<void> getReciters() async {
    recitersState = RecitersState.loading;
    notifyListeners();
    try {
      final result = await ApiManager.getReciters();
      reciters = result.reciters;
      recitersState = RecitersState.success;
      notifyListeners();
    } catch (expection) {
      log(expection.toString());
      recitersState = RecitersState.failure;
      notifyListeners();
    }
  }

  Radios? selectsRadio;
  Future<void> playRadio(Radios radio) async {
    if (selectsRadio == radio) {
      await _player.pause();
      selectsRadio = null;
    } else {
      await _player.setUrl(radio.url ?? "");
      _player.play();
      selectsRadio = radio;
    }
    notifyListeners();
  }

  Radios? selectedRadioForVolume;
  Future<void> changeVolume(Radios radio) async {
    if (selectsRadio != radio) return;
    if (selectedRadioForVolume == radio) {
      await _player.setVolume(1);
      selectedRadioForVolume = null;
    } else {
      await _player.setVolume(0);
      selectedRadioForVolume = radio;
    }
    notifyListeners();
  }

  int _currentSura = 1;
  String get formattedSuraNumber => _currentSura.toString().padLeft(3, '0');

  Reciters? selectedReciters;
  Future<void> playReciters(Reciters reciter) async {
    if (selectedReciters == reciter) {
      await _player.pause();
      selectedReciters = null;
    } else {
      String url = '${reciter.moshaf?.first?.server}001.mp3';
      await _player.setUrl(url);
      _player.play();
      selectedReciters = reciter;
    }
    notifyListeners();
  }

  Future<void> nextSura(Reciters reciter) async {
    if (_currentSura < 115) {
      _currentSura++;
      await _player.pause();
      String url = '${reciter.moshaf?.first?.server}$formattedSuraNumber.mp3';
      await _player.setUrl(url);
      _player.play();
      selectedReciters = reciter;
    }
    notifyListeners();
  }

  Future<void> previosSura(Reciters reciter) async {
    if (_currentSura > 1) {
      _currentSura--;
      await _player.pause();
      String url = '${reciter.moshaf?.first?.server}$formattedSuraNumber.mp3';
      await _player.setUrl(url);
      _player.play();
      selectedReciters = reciter;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _player.stop();
    _player.dispose();

    super.dispose();
  }
}
