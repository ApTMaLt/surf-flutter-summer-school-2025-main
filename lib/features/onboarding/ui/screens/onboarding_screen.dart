import 'package:flutter/material.dart';
import 'package:surf_places/assets/strings/app_strings.dart';
import 'package:surf_places/uikit/images/svg_picture_widget.dart';
import 'package:surf_places/uikit/themes/colors/app_color_theme.dart';
import 'package:surf_places/uikit/themes/text/app_text_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      asset: 'assets/icons/tutorial_1.svg',
      title: AppStrings.onboardingPage1Title,
      description: AppStrings.onboardingPage1Description,
    ),
    OnboardingPage(
      asset: 'assets/icons/tutorial_2.svg',
      title: AppStrings.onboardingPage2Title,
      description: AppStrings.onboardingPage2Description,
    ),
    OnboardingPage(
      asset: 'assets/icons/tutorial_3.svg',
      title: AppStrings.onboardingPage3Title,
      description: AppStrings.onboardingPage3Description,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onSkipPressed() => Navigator.of(context).pop();

  void _onStartPressed() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final colorTheme = AppColorTheme.of(context);
    final textTheme = AppTextTheme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) => _buildPage(_pages[index]),
            ),

            // Skip button
            Positioned(
              top: 0,
              right: 0,
              child: TextButton(
                onPressed: _onSkipPressed,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    AppStrings.onboardingSkipButton,
                    style: textTheme.textMedium.copyWith(color: colorTheme.accent),
                  ),
                ),
              ),
            ),

            // Фиксированный индикатор внизу экрана
            Positioned(
              bottom: 110, // Поднимаем выше при появлении кнопки
              left: 0,
              right: 0,
              child: _buildPageIndicator(colorTheme),
            ),

            // Кнопка "На старт" (только на последней странице)
            if (_currentPage == _pages.length - 1)
              Positioned(
                bottom: 40,
                left: 24,
                right: 24,
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _onStartPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorTheme.accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      AppStrings.onboardingStartButton,
                      style: textTheme.textMedium.copyWith(
                        color: colorTheme.neutralWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    final colorTheme = AppColorTheme.of(context);
    final textTheme = AppTextTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 100), // Отступ для индикатора и кнопки
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Иконка
              SvgPictureWidget(
                page.asset,
                width: 100,
                height: 100,
                color: colorTheme.textPrimary,
              ),
              const SizedBox(height: 40),

              // Заголовок
              Text(
                page.title,
                style: textTheme.title.copyWith(color: colorTheme.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // Описание
              Text(
                page.description,
                style: textTheme.text.copyWith(color: colorTheme.textSecondaryVariant),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicator(AppColorTheme colorTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? colorTheme.accent
                : colorTheme.inactive,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String asset;
  final String title;
  final String description;

  const OnboardingPage({
    required this.asset,
    required this.title,
    required this.description,
  });
}