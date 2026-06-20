import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/session_service.dart';
import '../widgets/app_logo.dart';
import 'main_shell.dart';
import 'register_page.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _handleSession();
  }

  Future<void> _handleSession() async {
    await Future.delayed(const Duration(seconds: 3));

    final hasLocalSession = await SessionService.isLoggedIn();
    final hasFirebaseUser = FirebaseAuth.instance.currentUser != null;

    if (!mounted) return;

    if (hasLocalSession && hasFirebaseUser) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        MainShell.routeName,
        (_) => false,
      );
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RegisterPage.routeName,
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppLogo(size: 120),
            SizedBox(height: 26),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
