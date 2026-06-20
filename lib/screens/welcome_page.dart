import 'package:flutter/material.dart';

import 'main_shell.dart';

class WelcomePage extends StatelessWidget {
  static const String routeName = '/welcome';

  const WelcomePage({super.key});

  static const String illustrationUrl =
      'https://images.unsplash.com/photo-1495020689067-958852a7765e?auto=format&fit=crop&w=1000&q=80';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 28),
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  illustrationUrl,
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 280,
                    alignment: Alignment.center,
                    color: const Color(0xFFE5EAF2),
                    child: const Icon(Icons.newspaper, size: 80),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'Welcome to SpaceNews Core Application',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0B1B3A),
                    ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Portal berita internasional bertema luar angkasa dengan fitur login, favorite, notifikasi, dan profil pengguna.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    MainShell.routeName,
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.rocket_launch),
                label: const Text('Mulai Membaca Berita'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
