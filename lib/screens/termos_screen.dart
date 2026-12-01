import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';
import 'package:cbt_esquilo_fennec/widgets/botao_cbt.dart';

class TermosScreen extends StatelessWidget {
  final VoidCallback onConcordo;

  const TermosScreen({super.key, required this.onConcordo});

  static const String _textoTermos =
      'ESTE PROGRAMA É PROPRIEDADE DO CENTRO DE INSTRUÇÃO DE AVIAÇÃO DO EXÉRCITO.\n'
      'FOI DESENVOLVIDO PELA SEÇÃO DE ENSINO ASSISTIDO POR COMPUTADOR.\n\n'
      'TODOS OS DIREITOS RESERVADOS - É PROIBIDA A REPRODUÇÃO TOTAL OU PARCIAL '
      'DE QUALQUER FORMA OU POR QUALQUER MEIO E PARA QUALQUER FIM.\n'
      'A VIOLAÇÃO DOS DIREITOS DE AUTOR (LEI Nº 9.609/98) É CRIME ESTABELECIDO '
      'PELO ARTIGO 184 DO CÓDIGO PENAL BRASILEIRO.';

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
            final isCompacto = tipo == TipoTelaCbt.mobilePaisagem;

            final tamanhoTitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 23.0,
              TipoTelaCbt.tabletPaisagem => 30.0,
              TipoTelaCbt.desktop => 36.0,
            };

            final tamanhoBrasao = switch (tipo) {
              TipoTelaCbt.mobilePaisagem =>
                (constraints.maxHeight * 0.46).clamp(120.0, 170.0),
              TipoTelaCbt.tabletPaisagem => 210.0,
              TipoTelaCbt.desktop => 260.0,
            };

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: isCompacto ? 12 : 28,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isCompacto ? 840 : 760),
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
                      SizedBox(height: isCompacto ? 14 : 24),
                      if (isCompacto)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: tamanhoBrasao,
                              height: tamanhoBrasao,
                              child: Image.asset(
                                'assets/images/brasao_ciavex.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _textoTermos,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.corpo.copyWith(
                                      fontSize: 13.0,
                                      height: 1.3,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  BotaoCbt(
                                    texto: 'Concordo',
                                    onPressed: onConcordo,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      else ...[
                        SizedBox(
                          width: tamanhoBrasao,
                          height: tamanhoBrasao,
                          child: Image.asset(
                            'assets/images/brasao_ciavex.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          _textoTermos,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.corpo,
                        ),
                        const SizedBox(height: 28),
                        BotaoCbt(texto: 'Concordo', onPressed: onConcordo),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
