import 'package:flutter/material.dart';

/// The public name of the program, used everywhere in the UI.
const String appName = 'دردشة معًا نتعلم';

/// Small brand mark for app bars. In an RTL layout the last item of
/// `AppBar.actions` appears at the top left of the screen.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Semantics(
        label: appName,
        child: Image.asset(
          'assets/app_logo.jpg',
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
