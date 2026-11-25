import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/widgets/botao_cbt.dart';

class TermosScreen extends StatelessWidget {
  final VoidCallback onConcordo;

  const TermosScreen({super.key, required this.onConcordo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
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
                  'ESTE PROGRAMA É PROPRIEDADE DO CENTRO DE INSTRUÇÃO DE AVIAÇÃO DO EXÉRCITO.\n'
                  'FOI DESENVOLVIDO PELA SEÇÃO DE ENSINO ASSISTIDO POR COMPUTADOR.\n\n'
                  'TODOS OS DIREITOS RESERVADOS - É PROIBIDA A REPRODUÇÃO TOTAL OU PARCIAL '
                  'DE QUALQUER FORMA OU POR QUALQUER MEIO E PARA QUALQUER FIM.\n'
                  'A VIOLAÇÃO DOS DIREITOS DE AUTOR (LEI Nº 9.609/98) É CRIME ESTABELECIDO '
                  'PELO ARTIGO 184 DO CÓDIGO PENAL BRASILEIRO.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.corpo,
                ),
                const SizedBox(height: 28),
                BotaoCbt(
                  texto: 'Concordo',
                  onPressed: onConcordo,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}