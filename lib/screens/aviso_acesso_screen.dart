import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';

class AvisoAcessoScreen extends StatelessWidget {
  final String mensagem;
  final VoidCallback onTentarNovamente;
  final VoidCallback? onVoltarRegistro;

  const AvisoAcessoScreen({
    super.key,
    required this.mensagem,
    required this.onTentarNovamente,
    this.onVoltarRegistro,
  });

  /// Frame 84 - Aguardando liberação de acesso
  factory AvisoAcessoScreen.aguardandoLiberacao({
    Key? key,
    required VoidCallback onTentarNovamente,
    required VoidCallback onVoltarRegistro,
  }) {
    return AvisoAcessoScreen(
      key: key,
      mensagem:
          'AGUARDANDO LIBERAÇÃO DE\nACESSO.\n\n'
          'ENTRE EM CONTATO COM A SEAC\n'
          'PELO TELEFONE:\n'
          '(11) 3278-4415\n'
          'OU E-MAIL:\n'
          'seac@ciavex.eb.mil.br',
      onTentarNovamente: onTentarNovamente,
      onVoltarRegistro: onVoltarRegistro,
    );
  }

  /// Frame 85 - Erro de conexão
  factory AvisoAcessoScreen.erroConexao({
    Key? key,
    required VoidCallback onTentarNovamente,
  }) {
    return AvisoAcessoScreen(
      key: key,
      mensagem:
          'ERRO DE CONEXÃO:\n\n'
          'VERIFIQUE SUA CONEXÃO OU TENTE MAIS\nTARDE.\n\n'
          'PERSISTINDO O PROBLEMA, ENTRE EM\n'
          'CONTATO COM A SEAC PELO TELEFONE:\n'
          '(11) 3278-4415\n'
          'OU E-MAIL:\n'
          'seac@ciavex.eb.mil.br',
      onTentarNovamente: onTentarNovamente,
    );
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
            final isCompacto = tipo == TipoTelaCbt.mobilePaisagem;

            final tamanhoTitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 24.0,
              TipoTelaCbt.tabletPaisagem => 30.0,
              TipoTelaCbt.desktop => 36.0,
            };

            final tamanhoSubtitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 14.5,
              TipoTelaCbt.tabletPaisagem => 18.0,
              TipoTelaCbt.desktop => 20.0,
            };

            final botaoTentar = SizedBox(
              width: isCompacto ? 190 : 210,
              height: isCompacto ? 38 : 44,
              child: ElevatedButton(
                onPressed: onTentarNovamente,
                child: const Text('Tentar novamente'),
              ),
            );

            final botaoVoltar = onVoltarRegistro != null
                ? TextButton(
                    onPressed: onVoltarRegistro,
                    child: Text(
                      'Voltar ao registro',
                      style: AppTextStyles.corpo.copyWith(
                        fontSize: isCompacto ? 14.5 : 16.0,
                      ),
                    ),
                  )
                : null;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: isCompacto ? 12 : 32,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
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
                      SizedBox(height: isCompacto ? 14 : 36),
                      Text(
                        mensagem,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.subtitulo.copyWith(
                          fontSize: tamanhoSubtitulo,
                          height: isCompacto ? 1.25 : 1.35,
                        ),
                      ),
                      SizedBox(height: isCompacto ? 18 : 40),
                      if (isCompacto && botaoVoltar != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            botaoTentar,
                            const SizedBox(width: 16),
                            botaoVoltar,
                          ],
                        )
                      else ...[
                        botaoTentar,
                        if (botaoVoltar != null) ...[
                          const SizedBox(height: 16),
                          botaoVoltar,
                        ],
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
