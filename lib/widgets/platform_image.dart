import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PlatformImage extends StatelessWidget {
  final File? file;
  final String? filePath;
  final BoxFit fit;
  final double? width;
  final double? height;

  const PlatformImage({
    super.key,
    this.file,
    this.filePath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // For web, we need to use Image.memory with bytes
      // Since we can't use Image.file on web
      return FutureBuilder<Uint8List?>(
        future: _loadImageBytes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container(
              width: width,
              height: height,
              color: Colors.grey.shade200,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          if (snapshot.hasData && snapshot.data != null) {
            return Image.memory(
              snapshot.data!,
              fit: fit,
              width: width,
              height: height,
            );
          }
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Icon(Icons.image_not_supported),
          );
        },
      );
    } else {
      // For mobile platforms, use Image.file
      final imageFile = file ?? (filePath != null ? File(filePath!) : null);
      if (imageFile == null) {
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          child: const Icon(Icons.image_not_supported),
        );
      }
      return Image.file(
        imageFile,
        fit: fit,
        width: width,
        height: height,
      );
    }
  }

  Future<Uint8List?> _loadImageBytes() async {
    if (kIsWeb) {
      // On web, we need to read the file as bytes
      // This is a simplified approach - in production, you might want to
      // store the bytes when the image is picked
      try {
        if (filePath != null) {
          // For web, filePath might be a data URL or we need to handle it differently
          // Since image_picker on web returns a different format, we'll handle it in the screens
          return null;
        }
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}








