import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cbt_esquilo_fennec/services/auth_service.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';

class RegistroScreen extends StatefulWidget {
  final void Function(StatusAcesso status) onResultado;

  const RegistroScreen({
    super.key,
    required this.onResultado,
  });

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _identidadeController = TextEditingController();
  final _tokenController = TextEditingController();

  bool _enviando = false;
  String? _mensagemErro;

  @override
  void dispose() {
    _identidadeController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _enviarCadastro() async {
    final identidade = _identidadeController.text.trim();
    final token = _tokenController.text.trim();

    if (identidade.isEmpty || token.isEmpty) {
      setState(() {
        _mensagemErro = 'Preencha a identidade e o token para continuar.';
      });
      return;
    }

    setState(() {
      _enviando = true;
      _mensagemErro = null;
    });

    final status = await AuthService.registrarEValidar(
      identidade: identidade,
      token: token,
    );

    if (!mounted) return;

    setState(() => _enviando = false);
    widget.onResultado(status);
  }

  Widget _campoTexto({
    required String label,
    required TextEditingController controller,
    bool apenasNumeros = false,
  }) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.label,
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 420,
          child: TextField(
            controller: controller,
            enabled: !_enviando,
            keyboardType:
                apenasNumeros ? TextInputType.number : TextInputType.text,
            inputFormatters:
                apenasNumeros ? [FilteringTextInputFormatter.digitsOnly] : null,
            style: AppTextStyles.campoTexto,
          ),
        ),
      ],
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
              const Text(
                'Digite sua identidade e token para\nrealizar o desbloqueio do aplicativo',
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitulo,
              ),
              const SizedBox(height: 24),
              _campoTexto(
                label: 'Identidade',
                controller: _identidadeController,
                apenasNumeros: true,
              ),
              const SizedBox(height: 18),
              _campoTexto(
                label: 'Token',
                controller: _tokenController,
              ),
              const SizedBox(height: 16),
              if (_mensagemErro != null) ...[
                Text(
                  _mensagemErro!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.alerta,
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: 135,
                height: 42,
                child: ElevatedButton(
                  onPressed: _enviando ? null : _enviarCadastro,
                  child: _enviando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.textoClaro,
                          ),
                        )
                      : const Text('Enviar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}