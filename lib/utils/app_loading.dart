import 'package:flutter/material.dart';

class AppLoading {
  static final AppLoading _instance = AppLoading._internal();

  factory AppLoading() => _instance;

  AppLoading._internal();

  final ValueNotifier<bool> _loading = ValueNotifier(false);
  final ValueNotifier<String?> _message = ValueNotifier(null);

  Color loadingColor = Colors.white;
  Color backgroundColor = Colors.black54;
  double indicatorSize = 50.0;

  static void show([String? message]) {
    _instance._message.value = message;
    _instance._loading.value = true;
  }

  static void dismiss() {
    _instance._loading.value = false;
    _instance._message.value = null;
  }

  Widget builder(BuildContext context, Widget? child) {
    return Stack(
      children: [
        if (child != null) child,
        ValueListenableBuilder<bool>(
          valueListenable: _loading,
          builder: (context, loading, _) {
            if (!loading) return const SizedBox.shrink();
            return AbsorbPointer(
              absorbing: true,
              child: Container(
                color: backgroundColor,
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: loadingColor),
                    ValueListenableBuilder<String?>(
                      valueListenable: _message,
                      builder: (context, message, _) {
                        if (message == null) return const SizedBox.shrink();
                        return Column(
                          children: [
                            const SizedBox(height: 16),
                            Text(
                              message,
                              style: TextStyle(
                                color: loadingColor,
                                fontSize: 16,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
