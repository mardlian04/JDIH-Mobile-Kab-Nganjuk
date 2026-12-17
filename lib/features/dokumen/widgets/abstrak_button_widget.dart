import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import '../../../core/utils/file_utils.dart';

class AbstrakButtonWidget extends StatefulWidget {
  final String urlAbstrak;
  final String fileName;

  const AbstrakButtonWidget({
    super.key,
    required this.urlAbstrak,
    required this.fileName,
  });

  @override
  State<AbstrakButtonWidget> createState() => _AbstrakButtonWidgetState();
}

class _AbstrakButtonWidgetState extends State<AbstrakButtonWidget> {
  bool loading = false;
  double progress = 0;

  final Color primaryColor = const Color(0xFF2563EB);
  final Color accentColor = const Color(0xFFF59E0B);

  Future<void> _openAbstrak() async {
    if (widget.urlAbstrak.trim().isEmpty) {
      _showSnack("Abstrak tidak tersedia", Colors.orange);
      return;
    }

    setState(() {
      loading = true;
      progress = 0;
    });

    try {
      final path = await FileUtils.downloadPdf(
        widget.urlAbstrak,
        "${widget.fileName}_abstrak.pdf",
            (p) {
          setState(() => progress = p);
        },
      );

      if (!mounted) return;

      setState(() => loading = false);

      if (path != null && File(path).existsSync()) {
        await OpenFile.open(path);
      } else {
        _showSnack("Gagal membuka abstrak", Colors.red);
      }
    } catch (e) {
      if (mounted) setState(() => loading = false);
      _showSnack("Terjadi kesalahan sistem", Colors.red);
    }
  }

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 18,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              "Abstrak",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Material(
          color: primaryColor,
          borderRadius: BorderRadius.circular(12),
          elevation: 2,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: loading ? null : _openAbstrak,
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (loading)
                    const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  else
                    const Icon(
                      Icons.picture_as_pdf_outlined,
                      size: 18,
                      color: Colors.white,
                    ),
                  const SizedBox(width: 10),
                  Text(
                    loading ? "Memuat Dokumen..." : "Lihat Abstrak",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (loading) ...[
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${(progress * 100).toStringAsFixed(0)}%",
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }
}