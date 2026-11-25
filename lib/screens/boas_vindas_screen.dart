import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/widgets/botao_cbt.dart';

class BoasVindasScreen extends StatelessWidget {
  final VoidCallback onTutorial;
  final VoidCallback onPrograma;

  const BoasVindasScreen({
    super.key,
    required this.onTutorial,
    required this.onPrograma,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'CBT Esquilo/Fennec AvEx',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.tituloApp,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 260,
                  height: 260,
                  child: Image.asset(
                    'assets/images/brasao_ciavex.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'VEJA NO TUTORIAL AS FUNÇÕES DE CADA OPÇÃO DESTE CBT.\n'
                  'SE PREFERIR CLIQUE EM PROGRAMA PARA EXECUTAR O CBT.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.corpo,
                ),
                const SizedBox(height: 28),
                BotaoCbt(
                  texto: 'Tutorial',
                  onPressed: onTutorial,
                ),
                const SizedBox(height: 14),
                BotaoCbt(
                  texto: 'Programa',
                  onPressed: onPrograma,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}