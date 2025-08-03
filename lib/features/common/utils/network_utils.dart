// lib/features/common/utils/network_utils.dart
import 'package:dio/dio.dart';

class NetworkUtils {
  static Future<bool> hasInternetConnection() async {
    try {
      final dio = Dio();
      await dio.get('https://www.google.com');
      return true;
    } on DioException {
      return false;
    }
  }
}