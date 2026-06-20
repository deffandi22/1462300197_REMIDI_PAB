import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/session_service.dart';
import 'register_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await SessionService.clearSession();
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      RegisterPage.routeName,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(child: Text('User tidak ditemukan.'));
    }

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data() ?? {};
        final name = (data['name'] ?? 'Pengguna SpaceNews').toString();
        final email = (data['email'] ?? user.email ?? '-').toString();
        final instagram = (data['instagram'] ?? '-').toString();
        final photoUrl = (data['photoUrl'] ?? '').toString();

        return ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 14),
            Center(
              child: CircleAvatar(
                radius: 58,
                backgroundColor: const Color(0xFF0B1B3A),
                backgroundImage:
                    photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                child: photoUrl.isEmpty
                    ? const Icon(Icons.person, size: 62, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              email,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            _ProfileTile(
              icon: Icons.person_outline,
              title: 'Nama Lengkap',
              value: name,
            ),
            _ProfileTile(
              icon: Icons.email_outlined,
              title: 'Email',
              value: email,
            ),
            _ProfileTile(
              icon: Icons.camera_alt_outlined,
              title: 'Akun Instagram',
              value: instagram,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout),
              label: const Text('Log Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0B1B3A)),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
