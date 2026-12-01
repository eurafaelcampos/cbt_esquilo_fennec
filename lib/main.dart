import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cbt_esquilo_fennec/services/auth_service.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/screens/splash_screen.dart';
import 'package:cbt_esquilo_fennec/screens/enviando_screen.dart';
import 'package:cbt_esquilo_fennec/screens/registro_screen.dart';
import 'package:cbt_esquilo_fennec/screens/aviso_acesso_screen.dart';
import 'package:cbt_esquilo_fennec/screens/termos_screen.dart';
import 'package:cbt_esquilo_fennec/screens/privacidade_screen.dart';
import 'package:cbt_esquilo_fennec/screens/boas_vindas_screen.dart';

import 'screens/tutorial_screen.dart';
import 'screens/menu_principal_screen.dart';
import 'screens/sobre_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const CbtApp());
}

enum _EtapaApp {
  splash,
  verificando,
  registro,
  aguardandoLiberacao,
  erroConexao,
  termos,
  privacidade,
  boasVindas,
  tutorial,
  programa,
  sobre,
}

class CbtApp extends StatefulWidget {
  const CbtApp({super.key});

  @override
  State<CbtApp> createState() => _CbtAppState();
}

class _CbtAppState extends State<CbtApp> {
  // Equivalente a (tiposysman == 2) do Animate
  static const bool _exibirPoliticaPrivacidade = true;

  _EtapaApp _etapa = _EtapaApp.splash;

  void _aplicarStatus(StatusAcesso status) {
    setState(() {
      switch (status) {
        case StatusAcesso.liberado:
          _etapa = _EtapaApp.termos;
        case StatusAcesso.precisaRegistro:
          _etapa = _EtapaApp.registro;
        case StatusAcesso.aguardandoLiberacao:
          _etapa = _EtapaApp.aguardandoLiberacao;
        case StatusAcesso.erroConexao:
          _etapa = _EtapaApp.erroConexao;
      }
    });
  }

  Future<void> _verificarAcesso() async {
    setState(() => _etapa = _EtapaApp.verificando);

    final status = await AuthService.verificarAcessoInicial();
    if (!mounted) return;

    _aplicarStatus(status);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CBT Esquilo/Fennec AvEx',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.tema,
      home: Builder(builder: (context) => _buildTelaAtual(context)),
    );
  }

  Widget _buildTelaAtual(BuildContext context) {
    switch (_etapa) {
      case _EtapaApp.splash:
        return SplashScreen(onFinished: _verificarAcesso);

      case _EtapaApp.verificando:
        return const EnviandoScreen();

      case _EtapaApp.registro:
        return RegistroScreen(onResultado: _aplicarStatus);

      case _EtapaApp.aguardandoLiberacao:
        return AvisoAcessoScreen.aguardandoLiberacao(
          onTentarNovamente: _verificarAcesso,
          onVoltarRegistro: () {
            setState(() => _etapa = _EtapaApp.registro);
          },
        );

      case _EtapaApp.erroConexao:
        return AvisoAcessoScreen.erroConexao(
          onTentarNovamente: _verificarAcesso,
        );

      case _EtapaApp.termos:
        return TermosScreen(
          onConcordo: () {
            setState(() {
              _etapa = _exibirPoliticaPrivacidade
                  ? _EtapaApp.privacidade
                  : _EtapaApp.boasVindas;
            });
          },
        );

      case _EtapaApp.privacidade:
        return PrivacidadeScreen(
          onConcordo: () {
            setState(() => _etapa = _EtapaApp.boasVindas);
          },
        );

      case _EtapaApp.boasVindas:
        return BoasVindasScreen(
          onTutorial: () {
            setState(() => _etapa = _EtapaApp.tutorial);
          },
          onPrograma: () {
            setState(() => _etapa = _EtapaApp.programa);
          },
        );

      case _EtapaApp.tutorial:
        return TutorialScreen(
          onVoltar: () {
            setState(() => _etapa = _EtapaApp.boasVindas);
          },
        );

      case _EtapaApp.programa:
        return MenuPrincipalScreen(
          onSelecionarCapitulo: (capitulo) {
            if (capitulo.numero == 22) {
              setState(() => _etapa = _EtapaApp.sobre);
              return;
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Selecionado: ${capitulo.rotuloCompleto}'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        );

      case _EtapaApp.sobre:
        return SobreScreen(
          onMenuPrincipal: () {
            setState(() => _etapa = _EtapaApp.programa);
          },
        );
    }
  }

  // ignore: unused_element
  Widget _telaProvisoria({required String titulo, required String mensagem}) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() => _etapa = _EtapaApp.boasVindas);
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(mensagem, style: AppTextStyles.tituloSecao),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await AuthService.limparRegistro();
                if (!mounted) return;
                setState(() => _etapa = _EtapaApp.registro);
              },
              child: const Text('Limpar registro (teste)'),
            ),
          ],
        ),
      ),
    );
  }
}
