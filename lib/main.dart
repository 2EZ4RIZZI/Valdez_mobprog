import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';

// App entry.
// TODO: In pubspec.yaml, replace 'surname' with your own surname
// (name: surname_mobprog). The folder name is surname_mobprog.

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          scrollBehavior: const _CleanScrollBehavior(),
          title: 'Ricci Valdez App',
          theme: ThemeData(
            brightness: Brightness.dark,
            colorScheme:
                ColorScheme.fromSeed(
                  seedColor: AppColors.red,
                  brightness: Brightness.dark,
                ).copyWith(
                  primary: AppColors.red,
                  onPrimary: AppColors.cream,
                  secondary: AppColors.orange,
                  onSecondary: AppColors.black,
                  tertiary: AppColors.yellow,
                  onTertiary: AppColors.black,
                  surface: AppColors.surface,
                  onSurface: AppColors.textPrimary,
                ),
            scaffoldBackgroundColor: AppColors.background,
            textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: AppColors.textPrimary,
              displayColor: AppColors.textPrimary,
            ),
            iconTheme: const IconThemeData(color: AppColors.textPrimary),
            dividerColor: AppColors.black,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.textPrimary,
              elevation: 1,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
          },
        );
      },
    );
  }
}

/// Disables Android 12+ Material 3's stretching overscroll effect so lists
/// scroll cleanly without vertically elongating cards at the edges.
class _CleanScrollBehavior extends MaterialScrollBehavior {
  const _CleanScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
