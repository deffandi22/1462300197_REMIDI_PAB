import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/detail_page.dart';
import 'screens/forgot_password_page.dart';
import 'screens/login_page.dart';
import 'screens/main_shell.dart';
import 'screens/register_page.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_page.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // File firebase_options.dart dibuat otomatis setelah menjalankan:
  // dart pub global activate flutterfire_cli
  // flutterfire configure
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const SpaceNewsCoreApp());
}

class SpaceNewsCoreApp extends StatelessWidget {
  const SpaceNewsCoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceNews Core',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        RegisterPage.routeName: (_) => const RegisterPage(),
        LoginPage.routeName: (_) => const LoginPage(),
        ForgotPasswordPage.routeName: (_) => const ForgotPasswordPage(),
        WelcomePage.routeName: (_) => const WelcomePage(),
        MainShell.routeName: (_) => const MainShell(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == DetailPage.routeName) {
          final args = settings.arguments;
          if (args is DetailPageArgs) {
            return MaterialPageRoute(
              builder: (_) => DetailPage(article: args.article),
            );
          }
        }
        return null;
      },
    );
  }
}
