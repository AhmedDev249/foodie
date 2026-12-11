import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

import 'login_screen.dart';

/// Plays the scooter animation when the app opens: it rides in from the left,
/// leaves to the right, then the login screen is shown.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const enterDuration = Duration(milliseconds: 900);
  static const exitDuration = Duration(milliseconds: 700);

  /// Time from loading until the scooter starts to leave.
  static const stayDuration = Duration(milliseconds: 3500);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  /// Horizontal position in screen widths: -1 is off to the left, 0 is centered
  /// and 1 is off to the right.
  late final AnimationController _position = AnimationController(
    vsync: this,
    lowerBound: -1,
    upperBound: 1,
    value: -1,
  );
  late final FileLoader _fileLoader = FileLoader.fromAsset(
    'assets/scooter_ride.riv',
    riveFactory: Factory.rive,
  );
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Fallback so the app never stays here if the file does not load.
    _timer = Timer(const Duration(seconds: 6), _openLogin);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _position.dispose();
    _fileLoader.dispose();
    super.dispose();
  }

  void _play() {
    _timer?.cancel();
    _position.animateTo(
      0,
      duration: SplashScreen.enterDuration,
      curve: Curves.easeOutCubic,
    );
    _timer = Timer(SplashScreen.stayDuration, () async {
      await _position.animateTo(
        1,
        duration: SplashScreen.exitDuration,
        curve: Curves.easeInCubic,
      );
      _openLogin();
    });
  }

  void _openLogin() {
    _timer?.cancel();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Same grey as the animation's own background, so no edges show.
      backgroundColor: const Color(0xFFF5F5F5),
      body: RiveWidgetBuilder(
        fileLoader: _fileLoader,
        onLoaded: (_) => _play(),
        onFailed: (_, _) => _openLogin(),
        builder: (context, state) => switch (state) {
          RiveLoaded() => AnimatedBuilder(
            animation: _position,
            builder: (_, child) => FractionalTranslation(
              translation: Offset(_position.value, 0),
              child: child,
            ),
            child: RiveWidget(controller: state.controller, fit: Fit.contain),
          ),
          _ => const SizedBox.shrink(),
        },
      ),
    );
  }
}
