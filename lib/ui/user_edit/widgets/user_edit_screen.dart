import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:magic/domain/model/user.dart' as magicUser;
import 'package:magic/ui/core/themes/app_theme.dart';
import 'package:magic/ui/core/ui/magic_dialog.dart';
import 'package:magic/ui/user_edit/view_model/user_edit_view_model.dart';
import 'package:provider/provider.dart';

class UserEditScreen extends StatefulWidget {
  const UserEditScreen({super.key});

  @override
  State<UserEditScreen> createState() => _UserEditScreenState();
}

class _UserEditScreenState extends State<UserEditScreen> {
  final _displayNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final user = magicUser.User();

  bool _isEditingName = false;

  @override
  void initState() {
    super.initState();
    _displayNameController.text = user.displayName ?? '';
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile'), elevation: 0),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.magicColor.withOpacity(0.05), Colors.transparent],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Picture Section
              _buildProfilePictureCard(),

              const SizedBox(height: 24),

              // User Info Section
              _buildUserInfoCard(),

              const SizedBox(height: 24),

              // Account Details Section
              _buildAccountDetailsCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePictureCard() {
    return Card(
      elevation: 8,
      shadowColor: AppTheme.magicColor.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.magicColor.withOpacity(0.1),
              AppTheme.magicColor.withOpacity(0.05),
            ],
          ),
          border: Border.all(
            color: AppTheme.magicColor.withOpacity(0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            // Profile Image
            Consumer<UserEditViewModel>(
              builder: (context, viewModel, child) {
                return Stack(
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.magicColor.withOpacity(0.3),
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.magicColor.withOpacity(0.2),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: user.photoUrl != null
                            ? Image.file(
                                File(user.photoUrl!),
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildImagePlaceholder(),
                              )
                            : _buildImagePlaceholder(),
                      ),
                    ),
                    if (viewModel.running)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withOpacity(0.5),
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            // Photo Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPhotoActionButton(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onPressed: () => _pickImage(ImageSource.gallery),
                ),
                const SizedBox(width: 16),
                _buildPhotoActionButton(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onPressed: () => _pickImage(ImageSource.camera),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.magicColor.withOpacity(0.3),
            AppTheme.magicColor.withOpacity(0.1),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.person,
          size: 64,
          color: AppTheme.magicColor.withOpacity(0.7),
        ),
      ),
    );
  }

  Widget _buildPhotoActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.magicColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        elevation: 4,
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return Card(
      elevation: 6,
      shadowColor: AppTheme.magicColor.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.magicColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.person_outline,
                  color: AppTheme.magicColor,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  'Display Name',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.magicColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _displayNameController,
                      readOnly: !_isEditingName,
                      decoration: InputDecoration(
                        hintText: 'Enter your display name',
                        prefixIcon: Icon(
                          Icons.badge,
                          color: AppTheme.magicColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppTheme.magicColor,
                            width: 2,
                          ),
                        ),
                        filled: !_isEditingName,
                        fillColor: _isEditingName
                            ? null
                            : Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest
                                  .withOpacity(0.3),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Display name cannot be empty';
                        }
                        if (value.trim().length < 3) {
                          return 'Name must be at least 3 characters';
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _saveName(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Consumer<UserEditViewModel>(
                    builder: (context, viewModel, child) {
                      if (viewModel.running) {
                        return Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppTheme.magicColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.magicColor,
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      return _isEditingName
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _displayNameController.text =
                                          user.displayName ?? '';
                                      _isEditingName = false;
                                    });
                                  },
                                  icon: const Icon(Icons.close),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.red.withOpacity(
                                      0.1,
                                    ),
                                    foregroundColor: Colors.red,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: _saveName,
                                  icon: const Icon(Icons.check),
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppTheme.magicColor
                                        .withOpacity(0.1),
                                    foregroundColor: AppTheme.magicColor,
                                  ),
                                ),
                              ],
                            )
                          : IconButton(
                              onPressed: () {
                                setState(() {
                                  _isEditingName = true;
                                });
                              },
                              icon: const Icon(Icons.edit),
                              style: IconButton.styleFrom(
                                backgroundColor: AppTheme.magicColor
                                    .withOpacity(0.1),
                                foregroundColor: AppTheme.magicColor,
                              ),
                            );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountDetailsCard() {
    return Card(
      elevation: 6,
      shadowColor: AppTheme.magicColor.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.magicColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: AppTheme.magicColor, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Account Details',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.magicColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildInfoRow(
              icon: Icons.email_outlined,
              label: 'Email',
              value: user.email,
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.magicColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 20,
                    color: AppTheme.magicColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Your account information is securely stored',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.magicColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.magicColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedImage = await ImagePicker().pickImage(source: source);

      if (pickedImage != null) {
        final viewModel = context.read<UserEditViewModel>();
        await viewModel.updateUserPhoto(pickedImage.path);

        if (viewModel.error != null && mounted) {
          MagicDialog.showError(
            context: context,
            title: 'Error updating photo',
            message: viewModel.error.toString(),
          );
        } else if (mounted) {
          MagicDialog.showSuccess(
            context: context,
            title: 'Photo updated!',
            message: 'Your profile photo has been updated successfully.',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        MagicDialog.showError(
          context: context,
          title: 'Error',
          message: 'Failed to pick image: ${e.toString()}',
        );
      }
    }
  }

  Future<void> _saveName() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<UserEditViewModel>();
    await viewModel.updateUserName(_displayNameController.text.trim());

    if (!mounted) return;

    if (viewModel.error != null) {
      MagicDialog.showError(
        context: context,
        title: 'Error updating name',
        message: viewModel.error.toString(),
      );
    } else {
      setState(() {
        user.displayName = _displayNameController.text.trim();
        _isEditingName = false;
      });

      MagicDialog.showSuccess(
        context: context,
        title: 'Name updated!',
        message: 'Your display name has been updated successfully.',
      );
    }
  }
}
