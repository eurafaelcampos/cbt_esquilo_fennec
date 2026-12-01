import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';
import 'package:cbt_esquilo_fennec/widgets/botao_cbt.dart';

class BoasVindasScreen extends StatelessWidget {
  final VoidCallback onTutorial;
  final VoidCallback onPrograma;

  const BoasVindasScreen({
    super.key,
    required this.onTutorial,
    required this.onPrograma,
  });

  static const String _textoInstrucao =
      'VEJA NO TUTORIAL AS FUNÇÕES DE CADA OPÇÃO DESTE CBT.\n'
      'SE PREFERIR CLIQUE EM PROGRAMA PARA EXECUTAR O CBT.';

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
                  constraints: BoxConstraints(maxWidth: isCompacto ? 840 : 720),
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
                                    _textoInstrucao,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.corpo.copyWith(
                                      fontSize: 13.5,
                                      height: 1.35,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  Wrap(
                                    spacing: 14,
                                    runSpacing: 10,
                                    alignment: WrapAlignment.center,
                                    children: [
                                      BotaoCbt(
                                        texto: 'Tutorial',
                                        onPressed: onTutorial,
                                      ),
                                      BotaoCbt(
                                        texto: 'Programa',
                                        onPressed: onPrograma,
                                      ),
                                    ],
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
                          _textoInstrucao,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.corpo,
                        ),
                        const SizedBox(height: 28),
                        BotaoCbt(texto: 'Tutorial', onPressed: onTutorial),
                        const SizedBox(height: 14),
                        BotaoCbt(texto: 'Programa', onPressed: onPrograma),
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
