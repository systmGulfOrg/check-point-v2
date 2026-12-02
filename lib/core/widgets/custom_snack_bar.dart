import 'dart:async';
import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import 'top_snack_bar_overlay_widget.dart';

class CustomSnackBar {
  static OverlayEntry? _overlayEntry;
  static Timer? _timer;

  static void show(
    BuildContext context, {
    required String message,
    Color? backgroundColor,
    Color? textColor,
    Color? accentColor,
    IconData? icon,
    Duration duration = const Duration(seconds: 3),
  }) {
    dismiss();

    final overlayState = Overlay.maybeOf(context, rootOverlay: true);
    if (overlayState == null) return;

    _overlayEntry = OverlayEntry(
      builder: (ctx) => TopSnackBarOverlayWidget(
        message: message,
        backgroundColor: backgroundColor ?? AppColors.brandInk,
        textColor: textColor ?? AppColors.white,
        accentColor: accentColor ?? AppColors.brandPrimary,
        icon: icon ?? Icons.info_outline_rounded,
        duration: duration,
        onDismiss: dismiss,
      ),
    );

    overlayState.insert(_overlayEntry!);

    _timer = Timer(duration, () {
      dismiss();
    });
  }

  static void dismiss() {
    _timer?.cancel();
    _timer = null;
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  static void showSuccess(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      backgroundColor: AppColors.brandInk,
      accentColor: AppColors.success,
      icon: Icons.check_circle_rounded,
      duration: duration,
    );
  }

  static void showError(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
  }) {
    show(
      context,
      message: message,
      backgroundColor: AppColors.brandInk,
      accentColor: AppColors.error,
      icon: Icons.error_rounded,
      duration: duration,
    );
  }

  static void showWarning(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      backgroundColor: AppColors.brandInk,
      accentColor: AppColors.warning,
      icon: Icons.warning_amber_rounded,
      duration: duration,
    );
  }

  static void showInfo(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    show(
      context,
      message: message,
      backgroundColor: AppColors.brandInk,
      accentColor: AppColors.brandPrimary,
      icon: Icons.notifications_active_rounded,
      duration: duration,
    );
  }
}

void showCustomSnackBar(
  BuildContext context, {
  required String message,
  Color? backgroundColor,
  Color? textColor,
  IconData? icon,
  Duration duration = const Duration(seconds: 3),
}) {
  CustomSnackBar.show(
    context,
    message: message,
    backgroundColor: backgroundColor,
    textColor: textColor,
    icon: icon,
    duration: duration,
  );
}
