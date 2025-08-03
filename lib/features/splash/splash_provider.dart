
import 'package:flutter/foundation.dart';


class SplashProvider with ChangeNotifier {
  Future<void> initializeApp() async {
    try {
      // Имитация загрузки
      await Future.delayed(const Duration(seconds: 2));
    } catch (e) {
      if (kDebugMode) {
        print('Splash initialization error: $e');
      }
    }
  }
}