import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_service.dart';

/// Keeps the user's chosen profile photo on the device (no backend).
///
/// The picked image is copied into the app's documents folder and its path
/// is remembered in SharedPreferences, keyed by the signed-in user's uid,
/// so each account keeps its own photo and it survives app restarts.
class ProfilePhotoService extends ChangeNotifier {
  ProfilePhotoService._();
  static final ProfilePhotoService instance = ProfilePhotoService._();

  final ImagePicker _picker = ImagePicker();

  String? _photoPath;
  String? _loadedKey;

  File? get photoFile => _photoPath == null ? null : File(_photoPath!);
  bool get hasPhoto => _photoPath != null;

  String get _uid => AuthService.instance.currentUser?.uid ?? 'guest';
  String get _prefsKey => 'profile_photo_$_uid';

  /// Loads the saved photo for the current user (re-loads if the user
  /// changed since the last call).
  Future<void> ensureLoaded() async {
    final key = _prefsKey;
    if (_loadedKey == key) return;
    _loadedKey = key;
    _photoPath = null;

    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString(key);
    _photoPath = (path != null && File(path).existsSync()) ? path : null;
    notifyListeners();
  }

  /// Opens the gallery or camera. Returns true if a new photo was saved,
  /// false if the user cancelled.
  Future<bool> pickPhoto(ImageSource source) async {
    final picked = await _picker.pickImage(
      source: source,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (picked == null) return false;

    // Copy out of the picker's temp/cache folder so the file isn't
    // cleaned up later. A new file name each time avoids Flutter showing
    // a stale cached image.
    final dir = await getApplicationDocumentsDirectory();
    final newPath =
        '${dir.path}/profile_${_uid}_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(picked.path).copy(newPath);

    await _deleteCurrentFile();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, newPath);
    _loadedKey = _prefsKey;
    _photoPath = newPath;
    notifyListeners();
    return true;
  }

  Future<void> removePhoto() async {
    await _deleteCurrentFile();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
    _photoPath = null;
    notifyListeners();
  }

  Future<void> _deleteCurrentFile() async {
    final path = _photoPath;
    if (path == null) return;
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {
      // Not critical if the old file can't be deleted.
    }
  }
}
