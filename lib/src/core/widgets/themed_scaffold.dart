import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Scaffold that keeps the status-bar icons readable in both themes:
/// light icons on the dark theme, dark icons on the light theme.
class ThemedScaffold extends StatelessWidget {
  const ThemedScaffold({super.key, this.body, this.bottomNavigationBar});

  final Widget? body;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          brightness == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
      child: Scaffold(body: body, bottomNavigationBar: bottomNavigationBar),
    );
  }
}
