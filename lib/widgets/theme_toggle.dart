import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import '../theme/theme_provider.dart';

class ThemeToggle extends StatelessWidget {
  final ThemeProvider themeProvider;
  final bool showLabel;
  final MainAxisAlignment alignment;

  const ThemeToggle({
    super.key,
    required this.themeProvider,
    this.showLabel = true,
    this.alignment = MainAxisAlignment.spaceBetween,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeProvider.themeNotifier,
      builder: (context, isDarkTheme, child) {
        return Row(
          mainAxisAlignment: alignment,
          children: [
            if (showLabel) ...[
              Icon(
                isDarkTheme ? FIcons.moon : FIcons.sun,
                color: FTheme.of(context).colors.foreground,
              ),
              const SizedBox(width: 12),
              Text(
                isDarkTheme ? 'Dark Theme' : 'Light Theme',
                style: FTheme.of(context).typography.base,
              ),
            ],
            const Spacer(),
            FSwitch(
              value: isDarkTheme,
              onChange: (value) => themeProvider.setTheme(value),
            ),
          ],
        );
      },
    );
  }
}

class ThemeToggleButton extends StatelessWidget {
  final ThemeProvider themeProvider;

  const ThemeToggleButton({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeProvider.themeNotifier,
      builder: (context, isDarkTheme, child) {
        return FButton(
          style: FButtonStyle.outline(),
          onPress: () => themeProvider.toggleTheme(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(isDarkTheme ? FIcons.sun : FIcons.moon, size: 16),
              const SizedBox(width: 8),
              Text(isDarkTheme ? 'Light Mode' : 'Dark Mode'),
            ],
          ),
        );
      },
    );
  }
}

class ThemeToggleListTile extends StatelessWidget {
  final ThemeProvider themeProvider;
  final VoidCallback? onTap;

  const ThemeToggleListTile({
    super.key,
    required this.themeProvider,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: themeProvider.themeNotifier,
      builder: (context, isDarkTheme, child) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: GestureDetector(
            onTap: () {
              themeProvider.toggleTheme();
              onTap?.call();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  Icon(isDarkTheme ? FIcons.moon : FIcons.sun),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Theme',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isDarkTheme ? 'Dark Mode' : 'Light Mode',
                          style: TextStyle(
                            fontSize: 12,
                            color: FTheme.of(context).colors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FSwitch(
                    value: isDarkTheme,
                    onChange: (value) {
                      themeProvider.setTheme(value);
                      onTap?.call();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
