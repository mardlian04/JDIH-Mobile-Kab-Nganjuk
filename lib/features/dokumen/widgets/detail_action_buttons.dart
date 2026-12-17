import 'package:flutter/material.dart';

class DetailActionButtons extends StatelessWidget {
  final bool loading;
  final String? localPath;
  final VoidCallback onOpenPdf;
  final VoidCallback onDownloadPdf;
  final VoidCallback onViewDownloadedPdf;

  const DetailActionButtons({
    super.key,
    required this.loading,
    this.localPath,
    required this.onOpenPdf,
    required this.onDownloadPdf,
    required this.onViewDownloadedPdf,
  });

  static const Color primary = Color(0xFF1E293B);
  static const Color accent = Color(0xFF2563EB);
  static const Color success = Color(0xFF16A34A);
  static const Color danger = Color(0xFFDC2626);

  @override
  Widget build(BuildContext context) {
    final bool isFileExists = localPath != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader(),
        const SizedBox(height: 12),

        loading
            ? const Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: CircularProgressIndicator(),
          ),
        )
            : Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _primaryButton(
                    icon: Icons.picture_as_pdf_outlined,
                    label: 'Buka PDF',
                    color: danger,
                    onTap: onOpenPdf,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _primaryButton(
                    icon: isFileExists
                        ? Icons.refresh_rounded
                        : Icons.download_rounded,
                    label: isFileExists
                        ? 'Buka File'
                        : 'Download',
                    color: accent,
                    onTap: onDownloadPdf,
                  ),
                ),
              ],
            ),
            if (isFileExists) ...[
              const SizedBox(height: 10),
              _secondaryButton(
                icon: Icons.folder_open_outlined,
                label: 'Buka File Lokal',
                onTap: onViewDownloadedPdf,
              ),
            ]
          ],
        )
      ],
    );
  }

  Widget _sectionHeader() {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          "Buka Dokumen",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _primaryButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: SizedBox(
          height: 48,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _secondaryButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}