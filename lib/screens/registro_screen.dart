import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cbt_esquilo_fennec/services/auth_service.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';

class RegistroScreen extends StatefulWidget {
  final void Function(StatusAcesso status) onResultado;

  const RegistroScreen({super.key, required this.onResultado});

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
    required double tamanhoLabel,
    double? larguraFixa,
    bool apenasNumeros = false,
    TextInputAction textInputAction = TextInputAction.next,
    VoidCallback? onSubmitted,
  }) {
    final campo = TextField(
      controller: controller,
      enabled: !_enviando,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted != null ? (_) => onSubmitted() : null,
      keyboardType: apenasNumeros ? TextInputType.number : TextInputType.text,
      inputFormatters: apenasNumeros
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      style: AppTextStyles.campoTexto,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.label.copyWith(fontSize: tamanhoLabel),
        ),
        const SizedBox(height: 6),
        if (larguraFixa != null)
          SizedBox(width: larguraFixa, child: campo)
        else
          campo,
      ],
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
              TipoTelaCbt.mobilePaisagem => 15.5,
              TipoTelaCbt.tabletPaisagem => 18.0,
              TipoTelaCbt.desktop => 20.0,
            };

            final tamanhoLabel = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 15.5,
              TipoTelaCbt.tabletPaisagem => 17.0,
              TipoTelaCbt.desktop => 18.0,
            };

            final larguraCampo = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => null,
              TipoTelaCbt.tabletPaisagem => 380.0,
              TipoTelaCbt.desktop => 420.0,
            };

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
                      SizedBox(height: isCompacto ? 12 : 36),
                      Text(
                        isCompacto
                            ? 'Digite sua identidade e token para realizar o desbloqueio do aplicativo'
                            : 'Digite sua identidade e token para\nrealizar o desbloqueio do aplicativo',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.subtitulo.copyWith(
                          fontSize: tamanhoSubtitulo,
                        ),
                      ),
                      SizedBox(height: isCompacto ? 14 : 24),
                      if (isCompacto)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _campoTexto(
                                label: 'Identidade',
                                controller: _identidadeController,
                                tamanhoLabel: tamanhoLabel,
                                apenasNumeros: true,
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _campoTexto(
                                label: 'Token',
                                controller: _tokenController,
                                tamanhoLabel: tamanhoLabel,
                                textInputAction: TextInputAction.done,
                                onSubmitted: _enviarCadastro,
                              ),
                            ),
                          ],
                        )
                      else ...[
                        _campoTexto(
                          label: 'Identidade',
                          controller: _identidadeController,
                          tamanhoLabel: tamanhoLabel,
                          larguraFixa: larguraCampo,
                          apenasNumeros: true,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 18),
                        _campoTexto(
                          label: 'Token',
                          controller: _tokenController,
                          tamanhoLabel: tamanhoLabel,
                          larguraFixa: larguraCampo,
                          textInputAction: TextInputAction.done,
                          onSubmitted: _enviarCadastro,
                        ),
                      ],
                      SizedBox(height: isCompacto ? 10 : 16),
                      if (_mensagemErro != null) ...[
                        Text(
                          _mensagemErro!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.alerta,
                        ),
                        SizedBox(height: isCompacto ? 8 : 12),
                      ],
                      SizedBox(height: isCompacto ? 6 : 20),
                      SizedBox(
                        width: 135,
                        height: isCompacto ? 38 : 42,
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
          },
        ),
      ),
    );
  }
}
