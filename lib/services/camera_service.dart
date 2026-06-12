import 'dart:io';

import 'package:image_picker/image_picker.dart';

class CameraService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> takePicture() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 1280,
      );

      if (photo == null) {
        return null;
      }

      return File(photo.path);
    } catch (error) {
      throw Exception('Gagal mengambil foto: $error');
    }
  }
}