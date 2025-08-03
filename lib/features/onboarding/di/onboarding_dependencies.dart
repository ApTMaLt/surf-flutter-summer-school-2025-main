
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:surf_places/features/onboarding/ui/screens/onboarding_screen.dart';

/// Зависимости для экрана онбординга.
abstract class OnboardingDependencies {
  static List<SingleChildWidget> providers() {
    return [
      Provider<OnboardingScreen>(
        create: (context) => const OnboardingScreen(),
      ),
    ];
  }
}