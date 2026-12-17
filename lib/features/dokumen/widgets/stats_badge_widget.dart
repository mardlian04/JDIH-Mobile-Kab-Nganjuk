import 'package:flutter/material.dart';

class StatsBadgeWidget extends StatelessWidget {
  final int view;
  final int download;

  const StatsBadgeWidget({
    super.key,
    required this.view,
    required this.download,
  });

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required String count,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.1), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: color.withValues(alpha: 0.8),
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2D3436),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Expanded(
            child: _buildBadge(
              icon: Icons.remove_red_eye_rounded,
              label: "DILIHAT",
              count: _formatNumber(view),
              color: const Color(0xFF0052D4),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildBadge(
              icon: Icons.file_download_rounded,
              label: "DIUNDUH",
              count: _formatNumber(download),
              color: const Color(0xFF00A36C),
            ),
          ),
        ],
      ),
    );
  }
}