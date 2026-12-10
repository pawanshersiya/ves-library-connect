import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/auth_service.dart';
import '../services/profile_photo_service.dart';
import '../theme/app_colors.dart';

enum _PhotoAction { gallery, camera, remove }

/// Round avatar that shows the user's initials, or their photo once one
/// has been chosen.
///
/// With `editable: true` (use this on the Profile page) tapping it opens
/// the image picker sheet (gallery / camera / remove). With
/// `editable: false` it's display-only and `onTap` (if any) is called.
class ProfileAvatar extends StatefulWidget {
  final double size;
  final bool editable;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    this.size = 52,
    this.editable = false,
    this.onTap,
  });

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  final ProfilePhotoService _photos = ProfilePhotoService.instance;

  @override
  void initState() {
    super.initState();
    _photos.ensureLoaded();
  }

  Future<void> _showOptions() async {
    final action = await showModalBottomSheet<_PhotoAction>(
      context: context,
      backgroundColor: AppColors.cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _PhotoSheet(hasPhoto: _photos.hasPhoto),
    );
    if (action == null || !mounted) return;

    try {
      switch (action) {
        case _PhotoAction.gallery:
          await _photos.pickPhoto(ImageSource.gallery);
          break;
        case _PhotoAction.camera:
          await _photos.pickPhoto(ImageSource.camera);
          break;
        case _PhotoAction.remove:
          await _photos.removePhoto();
          break;
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Couldn\'t update your photo. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _photos,
      builder: (context, _) {
        final file = _photos.photoFile;
        final auth = AuthService.instance;

        return GestureDetector(
          onTap: widget.editable ? _showOptions : widget.onTap,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.16),
                  spreadRadius: 4,
                ),
              ],
              image: file != null
                  ? DecorationImage(image: FileImage(file), fit: BoxFit.cover)
                  : null,
            ),
            alignment: Alignment.center,
            // Initials only until a photo is chosen.
            child: file == null
                ? Text(
              auth.isSignedIn ? auth.initials : '?',
              style: TextStyle(
                color: AppColors.maroonDark,
                fontSize: widget.size * 0.35,
                fontWeight: FontWeight.w700,
              ),
            )
                : null,
          ),
        );
      },
    );
  }
}

class _PhotoSheet extends StatelessWidget {
  final bool hasPhoto;
  const _PhotoSheet({required this.hasPhoto});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textMuted.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Profile photo',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            _SheetTile(
              icon: Icons.photo_library_outlined,
              label: 'Choose from gallery',
              onTap: () => Navigator.pop(context, _PhotoAction.gallery),
            ),
            _SheetTile(
              icon: Icons.photo_camera_outlined,
              label: 'Take a photo',
              onTap: () => Navigator.pop(context, _PhotoAction.camera),
            ),
            if (hasPhoto)
              _SheetTile(
                icon: Icons.delete_outline_rounded,
                label: 'Remove photo',
                onTap: () => Navigator.pop(context, _PhotoAction.remove),
              ),
          ],
        ),
      ),
    );
  }
}

class _SheetTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _SheetTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.pinkTint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.maroon, size: 22),
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}