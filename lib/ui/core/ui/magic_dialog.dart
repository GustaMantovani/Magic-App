import 'package:flutter/material.dart';
import 'package:magic/ui/core/themes/app_theme.dart';

class MagicDialog extends StatelessWidget {
  final String title;
  final String? message;
  final Widget? content;
  final IconData? icon;
  final Color? iconColor;
  final List<MagicDialogAction>? actions;
  final bool barrierDismissible;

  const MagicDialog({
    super.key,
    required this.title,
    this.message,
    this.content,
    this.icon,
    this.iconColor,
    this.actions,
    this.barrierDismissible = true,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppTheme.magicColor.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon section
            if (icon != null) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: (iconColor ?? AppTheme.magicColor).withValues(
                    alpha: 0.1,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: (iconColor ?? AppTheme.magicColor).withValues(
                      alpha: 0.3,
                    ),
                    width: 2,
                  ),
                ),
                child: Icon(
                  icon,
                  size: 48,
                  color: iconColor ?? AppTheme.magicColor,
                ),
              ),
              const SizedBox(height: 16),
            ] else
              const SizedBox(height: 24),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.magicColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 16),

            // Message or custom content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child:
                  content ??
                  (message != null
                      ? Text(
                          message!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        )
                      : const SizedBox.shrink()),
            ),

            const SizedBox(height: 24),

            // Actions
            if (actions != null && actions!.isNotEmpty)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: actions!.length == 1
                    ? SizedBox(
                        width: double.infinity,
                        child: _buildActionButton(context, actions!.first),
                      )
                    : Row(
                        children: [
                          for (int i = 0; i < actions!.length; i++) ...[
                            Expanded(
                              child: _buildActionButton(context, actions![i]),
                            ),
                            if (i < actions!.length - 1)
                              const SizedBox(width: 12),
                          ],
                        ],
                      ),
              )
            else
              const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, MagicDialogAction action) {
    final bool isPrimary = action.isPrimary;
    final bool isDestructive = action.isDestructive;

    Color backgroundColor;
    Color foregroundColor;

    if (isDestructive) {
      backgroundColor = Theme.of(context).colorScheme.error;
      foregroundColor = Colors.white;
    } else if (isPrimary) {
      backgroundColor = AppTheme.magicColor;
      foregroundColor = Colors.white;
    } else {
      backgroundColor = Theme.of(context).colorScheme.surfaceContainerHighest;
      foregroundColor = Theme.of(context).colorScheme.onSurface;
    }

    return ElevatedButton(
      onPressed: () {
        if (action.onPressed != null) {
          action.onPressed!();
        }
        if (action.autoClose) {
          Navigator.of(context).pop(action.result);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: isPrimary || isDestructive ? 4 : 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(
        action.label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isPrimary || isDestructive
              ? FontWeight.bold
              : FontWeight.w600,
        ),
      ),
    );
  }

  /// Shows a MagicDialog with the specified parameters
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? message,
    Widget? content,
    IconData? icon,
    Color? iconColor,
    List<MagicDialogAction>? actions,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => MagicDialog(
        title: title,
        message: message,
        content: content,
        icon: icon,
        iconColor: iconColor,
        actions: actions,
        barrierDismissible: barrierDismissible,
      ),
    );
  }

  /// Shows a simple confirmation dialog
  static Future<bool> showConfirmation({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    IconData icon = Icons.help_outline,
    bool isDestructive = false,
  }) async {
    final result = await show<bool>(
      context: context,
      title: title,
      message: message,
      icon: icon,
      iconColor: isDestructive ? Theme.of(context).colorScheme.error : null,
      actions: [
        MagicDialogAction(
          label: cancelLabel,
          isPrimary: false,
          onPressed: () {},
          result: false,
        ),
        MagicDialogAction(
          label: confirmLabel,
          isPrimary: true,
          isDestructive: isDestructive,
          onPressed: () {},
          result: true,
        ),
      ],
    );
    return result ?? false;
  }

  /// Shows an error dialog
  static Future<void> showError({
    required BuildContext context,
    required String title,
    String? message,
    String buttonLabel = 'OK',
  }) {
    return show(
      context: context,
      title: title,
      message: message,
      icon: Icons.error_outline,
      iconColor: Theme.of(context).colorScheme.error,
      actions: [
        MagicDialogAction(
          label: buttonLabel,
          isPrimary: true,
          onPressed: () {},
        ),
      ],
    );
  }

  /// Shows a success dialog
  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    String? message,
    String buttonLabel = 'OK',
  }) {
    return show(
      context: context,
      title: title,
      message: message,
      icon: Icons.check_circle_outline,
      iconColor: Colors.green,
      actions: [
        MagicDialogAction(
          label: buttonLabel,
          isPrimary: true,
          onPressed: () {},
        ),
      ],
    );
  }

  /// Shows an info dialog
  static Future<void> showInfo({
    required BuildContext context,
    required String title,
    String? message,
    Widget? content,
    String buttonLabel = 'OK',
  }) {
    return show(
      context: context,
      title: title,
      message: message,
      content: content,
      icon: Icons.info_outline,
      actions: [
        MagicDialogAction(
          label: buttonLabel,
          isPrimary: true,
          onPressed: () {},
        ),
      ],
    );
  }

  /// Shows a loading dialog
  static void showLoading({
    required BuildContext context,
    String title = 'Loading...',
    String? message,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => MagicDialog(
        title: title,
        message: message,
        content: const Padding(
          padding: EdgeInsets.symmetric(vertical: 16.0),
          child: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.magicColor),
            ),
          ),
        ),
        barrierDismissible: false,
      ),
    );
  }
}

class MagicDialogAction {
  final String label;
  final VoidCallback? onPressed;
  final bool isPrimary;
  final bool isDestructive;
  final bool autoClose;
  final dynamic result;

  const MagicDialogAction({
    required this.label,
    this.onPressed,
    this.isPrimary = false,
    this.isDestructive = false,
    this.autoClose = true,
    this.result,
  });
}
