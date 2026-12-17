import 'package:flutter/material.dart';
import '../../../models/peraturan_model.dart';
import '../../../core/utils/file_utils.dart';

class DetailProvider extends ChangeNotifier {
  String? localPath;
  bool loading = false;
  double downloadProgress = 0;

  Future<String?> openPdf(Peraturan data) async {
    loading = true;
    downloadProgress = 0;
    notifyListeners();

    final path = await FileUtils.downloadPdf(
      data.urlDownload,
      '${data.id}.pdf',
          (progress) {
        downloadProgress = progress;
        notifyListeners();
      },
    );

    loading = false;
    notifyListeners();

    if (path != null) {
      localPath = path;
    }

    return path;
  }

  Future<String?> downloadPdf(Peraturan data) async {
    loading = true;
    downloadProgress = 0;
    notifyListeners();

    final path = await FileUtils.downloadPdf(
      data.urlDownload,
      '${data.id}.pdf',
          (progress) {
        downloadProgress = progress;
        notifyListeners();
      },
    );

    loading = false;
    notifyListeners();

    if (path != null) {
      localPath = path;
    }

    return path;
  }
}