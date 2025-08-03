// features/splash/di/splash_dependencies.dart
import 'package:provider/provider.dart';
import 'package:surf_places/features/splash/splash_provider.dart';

class SplashDependencies {
  static List<ChangeNotifierProvider> providers() {
    return [
      ChangeNotifierProvider(create: (context) => SplashProvider()),
    ];
  }
}