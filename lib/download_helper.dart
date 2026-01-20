import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class DownloadHelper {
  static Future<void> downloadFile(
    String url,
    String fileName,
    Function(String) onSuccess,
    Function(String) onError,
    Function(int, int)? onProgress,
  ) async {
    try {
      if (kIsWeb) {
        // For web, use url_launcher to download
        try {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
            onSuccess("File download started in browser");
          } else {
            onError("Could not open download link");
          }
        } catch (e) {
          onError("Download failed: ${e.toString()}");
        }
        return;
      }

      // For mobile platforms
      if (Platform.isAndroid || Platform.isIOS) {
        // Request storage permission (only for Android/iOS)
        try {
          var status = await Permission.storage.status;
          if (!status.isGranted) {
            status = await Permission.storage.request();
            if (!status.isGranted) {
              onError("Storage permission denied");
              return;
            }
          }
        } catch (e) {
          // If permission handler fails, continue anyway
          // Some platforms might not need explicit permission
        }

        // Get download directory
        final dir = await getApplicationDocumentsDirectory();
        String savePath = "${dir.path}/$fileName";

        // Download file
        await Dio().download(
          url,
          savePath,
          onReceiveProgress: onProgress,
        );

        onSuccess("Downloaded successfully!\n$savePath");
      } else {
        // For other platforms (Windows, Linux, macOS)
        final dir = await getApplicationDocumentsDirectory();
        String savePath = "${dir.path}/$fileName";

        await Dio().download(
          url,
          savePath,
          onReceiveProgress: onProgress,
        );

        onSuccess("Downloaded successfully!\n$savePath");
      }
    } catch (e) {
      onError("Download failed: ${e.toString()}");
    }
  }
}

