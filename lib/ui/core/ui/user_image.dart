import 'dart:io';
import 'package:flutter/material.dart';
import 'package:magic/ui/core/themes/app_theme.dart';

class UserImage extends StatelessWidget {
  final String? imagePath;
  final double size;
  final bool showBorder;

  const UserImage({
    super.key,
    this.imagePath,
    this.size = 80,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(
                color: AppTheme.magicColor.withValues(alpha: 0.3),
                width: 3,
              )
            : null,
      ),
      child: ClipOval(
        child: imagePath != null
            ? Image.file(
                File(imagePath!),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(context),
              )
            : _buildPlaceholder(context),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.magicColor.withValues(alpha: 0.3),
            AppTheme.magicColor.withValues(alpha: 0.1),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.person,
          size: size * 0.5,
          color: AppTheme.magicColor.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}
