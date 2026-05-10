import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:typed_data';
import 'dart:convert' as convert;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ImageService {
  static final ImagePicker _picker = ImagePicker();
  
  // Prefix untuk menandai image sebagai base64 (untuk web)
  static const String base64Prefix = 'data:image/';

  /// Pick image from gallery
  /// Untuk web: returns base64 encoded image
  /// Untuk mobile/desktop: returns local file path
  static Future<String?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        if (kIsWeb) {
          return await _convertToBase64Web(image);
        } else {
          return await _saveImageToLocalDirectory(image);
        }
      }
      return null;
    } catch (e) {
      print('Error picking image: $e');
      return null;
    }
  }

  /// Pick image from camera
  /// Hanya untuk mobile/desktop
  static Future<String?> pickImageFromCamera() async {
    try {
      if (kIsWeb) {
        print('Camera is not available on web platform. Use gallery instead.');
        return null;
      }
      
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        return await _saveImageToLocalDirectory(image);
      }
      return null;
    } catch (e) {
      print('Error taking photo: $e');
      return null;
    }
  }

  /// Convert image to base64 untuk web
  static Future<String> _convertToBase64Web(XFile image) async {
    try {
      final bytes = await image.readAsBytes();
      final base64String = convert.base64Encode(bytes);
      // Mendeteksi mime type dari file extension
      final mimeType = _getMimeType(image.name);
      return '$base64Prefix$mimeType;base64,$base64String';
    } catch (e) {
      print('Error converting to base64: $e');
      rethrow;
    }
  }

  /// Get MIME type dari nama file
  static String _getMimeType(String fileName) {
    final ext = fileName.toLowerCase().split('.').last;
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'jpeg';
      case 'png':
        return 'png';
      case 'gif':
        return 'gif';
      case 'webp':
        return 'webp';
      default:
        return 'jpeg';
    }
  }

  /// Check if image path is base64 (web format)
  static bool isBase64Image(String imagePath) {
    return imagePath.startsWith(base64Prefix);
  }

  /// Decode base64 image to bytes
  static Uint8List? decodeBase64Image(String imagePath) {
    try {
      if (!isBase64Image(imagePath)) {
        return null;
      }
      // Extract base64 part
      final base64Part = imagePath.split(',').last;
      return convert.base64Decode(base64Part);
    } catch (e) {
      print('Error decoding base64: $e');
      return null;
    }
  }

  /// Save image to local app directory
  static Future<String> _saveImageToLocalDirectory(XFile image) async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagesDirPath = path.join(appDir.path, 'product_images');

      // Create images directory if it doesn't exist
      final Directory imagesDir = Directory(imagesDirPath);
      if (!await imagesDir.exists()) {
        await imagesDir.create(recursive: true);
      }

      // Generate unique filename
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(image.path)}';
      final String localPath = path.join(imagesDirPath, fileName);

      // Copy image to local directory
      await File(image.path).copy(localPath);

      return localPath;
    } catch (e) {
      print('Error saving image: $e');
      rethrow;
    }
  }

  /// Delete image file
  static Future<void> deleteImage(String imagePath) async {
    try {
      if (kIsWeb) {
        return; // Not supported on web
      }
      
      final File imageFile = File(imagePath);
      if (await imageFile.exists()) {
        await imageFile.delete();
      }
    } catch (e) {
      print('Error deleting image: $e');
    }
  }

  /// Check if image file exists
  static Future<bool> imageExists(String imagePath) async {
    try {
      if (kIsWeb) {
        return false; // Not supported on web
      }
      
      final File imageFile = File(imagePath);
      return await imageFile.exists();
    } catch (e) {
      return false;
    }
  }
}