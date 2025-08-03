import 'package:flutter/material.dart';
import 'package:surf_places/uikit/themes/colors/app_color_theme.dart';
import 'package:surf_places/uikit/themes/text/app_text_theme.dart';


class AnimatedPlacesAppBarTitle extends StatelessWidget {
  final String text;
  final AppTextTheme textTheme;
  final AppColorTheme colorTheme;
  final double shrinkOffset;
  final double expandedHeight;

  const AnimatedPlacesAppBarTitle({
    super.key,
    required this.text,
    required this.textTheme,
    required this.colorTheme,
    required this.shrinkOffset,
    required this.expandedHeight,
  });

  @override
  Widget build(BuildContext context) {
    final toolbarHeight = kToolbarHeight;
    final isExpanded = shrinkOffset < (expandedHeight - toolbarHeight - 1);

    return Padding(
      padding: EdgeInsets.only(
        bottom: !isExpanded ? 16.0 : 5.0,
        left: !isExpanded ? 16.0 : 0,
      ),
      child: Align(
        alignment: isExpanded ? Alignment.bottomLeft : Alignment.bottomCenter,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 100),
          style: !isExpanded
              ? textTheme.title.copyWith(color: colorTheme.textPrimary)
              : textTheme.text.copyWith(color: colorTheme.textPrimary),
          child: Text(text),
        ),
      ),
    );
  }
}