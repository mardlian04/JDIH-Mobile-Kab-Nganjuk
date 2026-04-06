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

  Future<void> _openAbstrak() async {
    if (widget.urlAbstrak.trim().isEmpty) {
      _showSnack("Abstrak tidak tersedia", Colors.orange);
      return;
    }

    setState(() {
      loading = true;
      progress = 0;
    });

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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF0D47A1),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: const Text(
              "Abstrak",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                OutlinedButton.icon(
                  onPressed: loading ? null : _openAbstrak,
                  icon: const Icon(
                    Icons.picture_as_pdf,
                    color: Color(0xFF0D47A1),
                  ),
                  label: const Text(
                    "Lihat Abstrak",
                    style: TextStyle(
                      color: Color(0xFF0D47A1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF0D47A1)),
                    backgroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                if (loading) ...[
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: progress),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "${(progress * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}