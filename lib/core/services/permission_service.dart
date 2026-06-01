import 'package:permission_handler/permission_handler.dart';

class PermissionService {

  /// CAMERA PERMISSION
  Future<bool>
      requestCameraPermission()
  async {

    final status =
        await Permission.camera
            .request();

    return status.isGranted;
  }

  /// GALLERY PERMISSION
  Future<bool>
      requestGalleryPermission()
  async {

    final status =
        await Permission.storage
            .request();

    return status.isGranted;
  }

  /// STORAGE PERMISSION
  Future<bool>
      requestStoragePermission()
  async {

    final status =
        await Permission.storage
            .request();

    return status.isGranted;
  }

  /// CHECK CAMERA
  Future<bool>
      isCameraPermissionGranted()
  async {

    return await Permission.camera
        .isGranted;
  }

  /// CHECK GALLERY
  Future<bool>
      isGalleryPermissionGranted()
  async {

    return await Permission.storage
        .isGranted;
  }

  /// OPEN APP SETTINGS
  Future<void> openSettings()
  async {

    await openAppSettings();
  }  
}