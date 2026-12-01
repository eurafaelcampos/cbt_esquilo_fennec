import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';

class EnviandoScreen extends StatelessWidget {
  final String mensagem;

  const EnviandoScreen({super.key, this.mensagem = 'Enviando informações...'});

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

            final tamanhoSubtitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 16.0,
              TipoTelaCbt.tabletPaisagem => 18.0,
              TipoTelaCbt.desktop => 20.0,
            };

            final espacamentoSubtitulo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 14.0,
              TipoTelaCbt.tabletPaisagem => 20.0,
              TipoTelaCbt.desktop => 24.0,
            };

            final espacamentoSpinner = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 32.0,
              TipoTelaCbt.tabletPaisagem => 48.0,
              TipoTelaCbt.desktop => 64.0,
            };

            final tamanhoSpinner = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 32.0,
              TipoTelaCbt.tabletPaisagem => 36.0,
              TipoTelaCbt.desktop => 40.0,
            };

            return Center(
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
                    SizedBox(height: espacamentoSubtitulo),
                    Text(
                      mensagem,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subtitulo.copyWith(
                        fontSize: tamanhoSubtitulo,
                      ),
                    ),
                    SizedBox(height: espacamentoSpinner),
                    SizedBox(
                      width: tamanhoSpinner,
                      height: tamanhoSpinner,
                      child: const CircularProgressIndicator(
                        strokeWidth: 3.5,
                        color: AppColors.textoClaro,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
