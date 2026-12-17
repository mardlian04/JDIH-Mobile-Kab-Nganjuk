import 'package:flutter/material.dart';

class DownloadProgressWidget extends StatelessWidget {
  final bool loading;
  final double progress;

  const DownloadProgressWidget({
    super.key,
    required this.loading,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    if (!loading) return const SizedBox();

    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Mengunduh..."),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: progress),
          const SizedBox(height: 8),
          Text("${(progress * 100).toStringAsFixed(0)} %"),
        ],
      ),
    );
  }
}