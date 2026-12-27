import 'package:dio/dio.dart';
import 'package:islami_app/core/apis/end_points.dart';
import 'package:islami_app/models/radio_models/radio_model.dart';
import 'package:islami_app/models/radio_models/reciters_model.dart';

abstract class ApiManager {
  static final Dio _dio = Dio(BaseOptions(baseUrl: EndPoints.baseUrl));

  // Radio
  static Future<RadioModel> getRadio() async {
    final response = await _dio.get(EndPoints.radioEndPoint);
    if (response.statusCode == 200) {
      return RadioModel.fromJson(response.data);
    } else {
      throw Exception('Fail to load radios');
    }
  }

  // Reciters
  static Future<RecitersModel> getReciters() async {
    final response = await _dio.get(EndPoints.recitersEndPoint);
    if (response.statusCode == 200) {
      return RecitersModel.fromJson(response.data);
    } else {
      throw Exception('Fail to load reciters');
    }
  }
}
