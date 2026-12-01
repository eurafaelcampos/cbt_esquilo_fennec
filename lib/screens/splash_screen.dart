import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';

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
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..addStatusListener((status) {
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
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final tipo = ResponsivoCbt.tipoTela(
              constraints.maxWidth,
              constraints.maxHeight,
            );

            final tamanhoTitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 24.0,
              TipoTelaCbt.tabletPaisagem => 30.0,
              TipoTelaCbt.desktop => 36.0,
            };

            final tamanhoBrasao = switch (tipo) {
              TipoTelaCbt.mobilePaisagem =>
                (constraints.maxHeight * 0.45).clamp(130.0, 190.0),
              TipoTelaCbt.tabletPaisagem => 230.0,
              TipoTelaCbt.desktop => 280.0,
            };

            final espacamento = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 14.0,
              TipoTelaCbt.tabletPaisagem => 24.0,
              TipoTelaCbt.desktop => 32.0,
            };

            final larguraMaximaBarra = (constraints.maxWidth * 0.35).clamp(
              200.0,
              400.0,
            );

            return Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'CBT Esquilo/Fennec AvEx',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.tituloApp.copyWith(
                            fontSize: tamanhoTitulo,
                          ),
                        ),
                        SizedBox(height: espacamento),
                        SizedBox(
                          width: tamanhoBrasao,
                          height: tamanhoBrasao,
                          child: Image.asset(
                            'assets/images/brasao_ciavex.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: tipo == TipoTelaCbt.mobilePaisagem ? 12 : 16,
                  bottom: tipo == TipoTelaCbt.mobilePaisagem ? 10 : 14,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      final width =
                          larguraMaximaBarra *
                          (0.06 + (0.94 * _controller.value));
                      return Container(
                        width: width,
                        height: tipo == TipoTelaCbt.mobilePaisagem ? 6 : 8,
                        color: AppColors.destaqueLaranja,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
