import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';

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
      mensagem: 'AGUARDANDO LIBERAÇÃO DE\nACESSO.\n\n'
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
      mensagem: 'ERRO DE CONEXÃO:\n\n'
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
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'CBT Esquilo/Fennec AvEx',
                textAlign: TextAlign.center,
                style: AppTextStyles.tituloApp,
              ),
              const SizedBox(height: 36),
              Text(
                mensagem,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitulo,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 210,
                height: 44,
                child: ElevatedButton(
                  onPressed: onTentarNovamente,
                  child: const Text('Tentar novamente'),
                ),
              ),
              if (onVoltarRegistro != null) ...[
                const SizedBox(height: 16),
                TextButton(
                  onPressed: onVoltarRegistro,
                  child: const Text(
                    'Voltar ao registro',
                    style: AppTextStyles.corpo,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}