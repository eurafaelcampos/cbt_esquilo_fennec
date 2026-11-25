import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';

class EnviandoScreen extends StatelessWidget {
  final String mensagem;

  const EnviandoScreen({
    super.key,
    this.mensagem = 'Enviando informações...',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'CBT Esquilo/Fennec AvEx',
                textAlign: TextAlign.center,
                style: AppTextStyles.tituloApp,
              ),
              const SizedBox(height: 24),
              Text(
                mensagem,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitulo,
              ),
              const SizedBox(height: 64),
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3.5,
                  color: AppColors.textoClaro,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}