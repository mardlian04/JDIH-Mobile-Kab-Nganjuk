import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class FileUtils {
  static Future<String?> downloadPdf(
      String url,
      String fileName,
      Function(double progress)? onProgress,
      ) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final filePath = "${dir.path}/$fileName";
      final file = File(filePath);

      if (await file.exists()) {
        return filePath;
      }

      final dio = Dio();

      await dio.download(
        url,
        filePath,
        options: Options(
          headers: {
            "User-Agent": "Mozilla/5.0",
            "Accept": "*/*",
          },
          responseType: ResponseType.bytes,
          followRedirects: true,
          receiveTimeout: const Duration(seconds: 60),
        ),
        onReceiveProgress: (received, total) {
          if (total > 0 && onProgress != null) {
            onProgress(received / total);
          }
        },
      );

      return filePath;
    } catch (e) {
      return null;
    }
  }
}