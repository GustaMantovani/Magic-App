import 'dart:io';
import 'package:flutter/material.dart';

class UserImage extends StatelessWidget {
  final String? imagePath;
  final double size;

  const UserImage({super.key, this.imagePath, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: imagePath != null
          ? Image.file(File(imagePath!), fit: BoxFit.cover)
          : Image.asset("assets/user_without_image.jpeg", fit: BoxFit.cover),
    );
  }
}
