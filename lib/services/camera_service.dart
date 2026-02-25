import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraService {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> captureImage() async {
    final status = await Permission.camera.request();

    if (!status.isGranted) {
      return null;
    }

    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 75,
    );

    if (photo == null) return null;

    return File(photo.path);
  }
}
