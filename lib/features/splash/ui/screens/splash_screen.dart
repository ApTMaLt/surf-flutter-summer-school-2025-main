import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:surf_places/features/splash/splash_provider.dart';
import 'package:surf_places/features/tabs_screen/tabs_screen.dart';
import 'package:surf_places/uikit/images/svg_picture_widget.dart';
import 'package:surf_places/uikit/themes/colors/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    final splashProvider = Provider.of<SplashProvider>(context, listen: false);
    await splashProvider.initializeApp();

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const TabsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.colorWhiteYellow2, // Жёлто-зелёный (левый край)
              AppColors.colorWhiteGreen2,  // Зелёный (правый край)
            ],
            stops: [0.0, 1.0], // Чёткий переход без промежуточных цветов
          ),
        ),
        child: Center(
          child: _buildAnimatedLogo(),
        ),
      ),
    );
  }

  Widget _buildAnimatedLogo() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.5, end: 1.5),
      duration: const Duration(milliseconds: 2000),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: SvgPictureWidget(
            'assets/icons/splash_logo.svg',
            width: 150,
            height: 150,
            color: Colors.white, // Белый логотип для контраста
          ),
        );
      },
    );
  }
}