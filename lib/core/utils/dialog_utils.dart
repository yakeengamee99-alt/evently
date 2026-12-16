import 'package:evently/core/extension/widget_extension.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static Future<void> showLoading(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            8.horizontalSpacing,
            Text("Loading..."),
          ],
        ),
      ),
    );
  }

  static void showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  static Future<void> showAlertDialog(
    BuildContext context, {
    String? title,
    String? content,
    String? positiveActionTitle,
    Future<void> Function()? posAction,
    String? nagativeActionTitle,
    Future<void> Function()? negAction,
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: content != null ? Text(content) : null,
        title: title != null ? Text(title) : null,
        actions: [
          if (positiveActionTitle != null)
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                if (posAction != null) {
                  await posAction();
                }
              },
              child: Text(positiveActionTitle),
            ),
          if (nagativeActionTitle != null)
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                if (negAction != null) {
                  await negAction();
                }
              },
              child: Text(nagativeActionTitle),
            ),
        ],
      ),
    );
  }
}
