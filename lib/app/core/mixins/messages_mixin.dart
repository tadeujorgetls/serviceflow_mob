import 'package:flutter/material.dart';

mixin MessagesMixin {
  void showSuccess(BuildContext context, String message) => _show(context, message, const Duration(seconds: 3));
  void showWarning(BuildContext context, String message) => _show(context, message, const Duration(seconds: 4));
  void showError(BuildContext context, String message) => _show(context, message, const Duration(seconds: 6));

  void _show(BuildContext context, String message, Duration duration) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), duration: duration));
  }
}
