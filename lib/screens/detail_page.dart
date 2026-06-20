import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/article_model.dart';

class DetailPageArgs {
  final ArticleModel article;

  const DetailPageArgs(this.article);
}

class DetailPage extends StatefulWidget {
  static const String routeName = '/detail';

  final ArticleModel article;

  const DetailPage({
    super.key,
    required this.article,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _isFavorite = false;
  bool _loadingFavorite = true;

  String get _favoriteDocId {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'guest';
    return '${uid}_${widget.article.id}';
  }

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final doc = await FirebaseFirestore.instance
        .collection('favorites')
        .doc(_favoriteDocId)
        .get();

    if (!mounted) return;
    setState(() {
      _isFavorite = doc.exists;
      _loadingFavorite = false;
    });
  }

  Future<void> _toggleFavorite() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _showMessage('Silakan login terlebih dahulu.');
      return;
    }

    setState(() => _loadingFavorite = true);

    final ref = FirebaseFirestore.instance
        .collection('favorites')
        .doc(_favoriteDocId);

    if (_isFavorite) {
      await ref.delete();
      _showMessage('Berita dihapus dari favorite.');
    } else {
      await ref.set(
        widget.article.toFavoriteMap(
          userId: user.uid,
          userEmail: user.email ?? '',
        ),
      );
      _showMessage('Berita berhasil disimpan ke favorite.');
    }

    if (!mounted) return;
    setState(() {
      _isFavorite = !_isFavorite;
      _loadingFavorite = false;
    });
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Berita'),
        actions: [
          IconButton(
            onPressed: _loadingFavorite ? null : _toggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          if (article.imageUrl.isNotEmpty)
            Image.network(
              article.imageUrl,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 280,
                alignment: Alignment.center,
                color: const Color(0xFFE5EAF2),
                child: const Icon(Icons.broken_image, size: 60),
              ),
            )
          else
            Container(
              height: 280,
              alignment: Alignment.center,
              color: const Color(0xFFE5EAF2),
              child: const Icon(Icons.image_not_supported, size: 60),
            ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.newsSite,
                  style: const TextStyle(
                    color: Color(0xFF1E88E5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0B1B3A),
                      ),
                ),
                const SizedBox(height: 12),
                if (article.publishedAt.isNotEmpty)
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          article.publishedAt,
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 20),
                Text(
                  'Summary',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.summary,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.55,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
