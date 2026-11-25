import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback? onFinished;

  const SplashScreen({super.key, this.onFinished});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onFinished?.call();
        }
      });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'CBT Esquilo/Fennec AvEx',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.tituloApp,
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: 280,
                  height: 280,
                  child: Image.asset(
                    'assets/images/brasao_ciavex.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 8,
            bottom: 14,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final width = 360 * (0.06 + (0.94 * _controller.value));
                return Container(
                  width: width,
                  height: 8,
                  color: AppColors.destaqueLaranja,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}