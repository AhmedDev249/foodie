import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoActivityIndicator;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';
import 'stagger_in.dart';

const _darkGreen = Color(0xFF3E4E1D);
const _green = Color(0xFF7E9D43);
const _lightGreen = Color(0xFFA6CB5C);
const _fieldFill = Color(0xFFF5F6F2);
const _ink = Color(0xFF15170F);
const _grey = Color(0xFFA9ACA4);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;
  bool _keepSignedIn = true;
  bool _loading = false;

  Future<void> _logIn() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    // No real backend: the delay just shows the loading state.
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const HomeScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Header(),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const StaggerIn(
                      delay: 240,
                      child: Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                          color: _ink,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const StaggerIn(
                      delay: 300,
                      child: _InputField(
                        hint: 'Email or phone',
                        icon: Icons.mail_outline_rounded,
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ),
                    const SizedBox(height: 25),
                    StaggerIn(
                      delay: 360,
                      child: _InputField(
                        hint: 'Password',
                        icon: Icons.lock_outline_rounded,
                        obscure: _obscure,
                        suffix: IconButton(
                          onPressed: () => setState(() => _obscure = !_obscure),
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: _grey,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    StaggerIn(delay: 420, child: _buildOptions()),
                    const SizedBox(height: 24),
                    StaggerIn(
                      delay: 480,
                      child: _LoginButton(loading: _loading, onTap: _logIn),
                    ),
                    const SizedBox(height: 22),
                    const StaggerIn(
                      delay: 540,
                      from: Offset.zero,
                      child: _OrDivider(),
                    ),
                    const SizedBox(height: 20),
                    const StaggerIn(
                      delay: 600,
                      child: Row(
                        children: [
                          Expanded(
                            child: _SocialButton(
                              label: 'Google',
                              icon: CustomPaint(
                                size: Size.square(18),
                                painter: _GoogleLogoPainter(),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _SocialButton(
                              label: 'Apple',
                              icon: Icon(
                                Icons.apple,
                                size: 23,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const StaggerIn(
                      delay: 660,
                      child: Text.rich(
                        TextSpan(
                          text: "Don't have an account? ",
                          children: [
                            TextSpan(
                              text: 'Sign Up',
                              style: TextStyle(
                                color: _green,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF85887F),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptions() {
    return Row(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _keepSignedIn = !_keepSignedIn),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: _keepSignedIn ? _lightGreen : _fieldFill,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: _keepSignedIn
                    ? const Icon(Icons.check, size: 15, color: _darkGreen)
                    : null,
              ),
              const SizedBox(width: 9),
              const Text(
                'Keep me signed in',
                style: TextStyle(fontSize: 13, color: Color(0xFF75786F)),
              ),
            ],
          ),
        ),
        const Spacer(),
        const Text(
          'Forgot Password?',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: _green,
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 282,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF445621), _green, _lightGreen],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: const Stack(
        children: [
          Positioned(
            right: 8,
            top: 66,
            width: 200,
            // Rides in from the right edge of the header.
            child: StaggerIn(
              delay: 300,
              duration: 900,
              from: Offset(1.1, 0),
              child: Image(image: AssetImage('assets/delivery.png')),
            ),
          ),
          Positioned(
            left: 24,
            top: 68,
            child: StaggerIn.scale(
              delay: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'Food',
                      children: [
                        TextSpan(
                          text: 'ie',
                          style: TextStyle(color: _lightGreen),
                        ),
                        TextSpan(text: '.'),
                      ],
                    ),
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Hot meals,\nright at your door.',
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.4,
                      color: Color(0xCCFFFFFF),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.keyboardType,
  });

  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color, width: 1.5),
    );

    return TextField(
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 15, color: _ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 15, color: _grey),
        filled: true,
        fillColor: _fieldFill,
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 10),
          child: Icon(icon, color: _grey, size: 21),
        ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffix == null
            ? null
            : Padding(padding: const EdgeInsets.only(right: 6), child: suffix),
        enabledBorder: border(Colors.transparent),
        focusedBorder: border(_lightGreen),
      ),
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({required this.loading, required this.onTap});

  final bool loading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: _green,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Center(
            child: loading
                ? const CupertinoActivityIndicator(
                    color: Colors.white,
                    radius: 12,
                  )
                : const Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(color: Color(0xFFEDEEEA)));
    return const Row(
      children: [
        line,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'Or continue with',
            style: TextStyle(fontSize: 12.5, color: _grey),
          ),
        ),
        line,
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.icon});

  final String label;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _fieldFill,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () {},
        child: SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(width: 11),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The four-colour Google "G".
class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.22;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    void arc(Color color, double start, double sweep) => canvas.drawArc(
      rect,
      start * math.pi / 180,
      sweep * math.pi / 180,
      false,
      paint..color = color,
    );

    arc(const Color(0xFF4285F4), 0, 45);
    arc(const Color(0xFF34A853), 45, 105);
    arc(const Color(0xFFFBBC05), 150, 60);
    arc(const Color(0xFFEA4335), 210, 105);

    canvas.drawRect(
      Rect.fromLTWH(
        size.width / 2,
        size.height / 2 - stroke / 2,
        size.width / 2,
        stroke,
      ),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(_GoogleLogoPainter oldDelegate) => false;
}
