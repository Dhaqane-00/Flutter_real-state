import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'screens/Home/navigation/bottom_navigation.dart';
import 'theme/theme_provider.dart';

void main() {
  runApp(const Application());
}

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  late final ThemeProvider _themeProvider;

  @override
  void initState() {
    super.initState();
    _themeProvider = ThemeProvider();
  }

  @override
  void dispose() {
    _themeProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _themeProvider.themeNotifier,
      builder: (context, isDarkTheme, child) {
        final theme = _themeProvider.currentTheme;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          // TODO: replace with your application's supported locales.
          supportedLocales: FLocalizations.supportedLocales,
          // TODO: add your application's localizations delegates.
          localizationsDelegates: const [
            ...FLocalizations.localizationsDelegates,
          ],
          builder: (_, child) => FTheme(data: theme, child: child!),
          theme: theme.toApproximateMaterialTheme(),
          // You can also replace FScaffold with Material Scaffold.
          home: BottomNavigation(themeProvider: _themeProvider),
        );
      },
    );
  }
}
