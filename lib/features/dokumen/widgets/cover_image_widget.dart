import 'package:flutter/material.dart';

class CoverImageWidget extends StatelessWidget {
  final String url;

  const CoverImageWidget({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final imageUrl = url.trim();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        color: Colors.black12,
        width: double.infinity,
        height: 250,
        child: imageUrl.isEmpty
            ? _placeholder()
            : GestureDetector(
          onTap: () => _openPreview(context, imageUrl),
          child: Image.network(
            imageUrl,
            fit: BoxFit.contain,
            width: double.infinity,
            height: double.infinity,
            headers: const {
              "User-Agent": "Mozilla/5.0",
            },
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;

              return const Center(
                child: CircularProgressIndicator(),
              );
            },
            errorBuilder: (_, __, ___) => _placeholder(),
          ),
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      height: 250,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.image_not_supported_rounded,
            size: 50,
            color: Colors.grey,
          ),
          SizedBox(height: 10),
          Text(
            "Sampul tidak tersedia",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _openPreview(BuildContext context, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.black),
          body: Center(
            child: InteractiveViewer(
              child: Image.network(
                url,
                headers: const {
                  "User-Agent": "Mozilla/5.0",
                },
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.broken_image,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}