import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

enum StatusAcesso {
  liberado,
  precisaRegistro,
  aguardandoLiberacao,
  erroConexao,
}

class AuthService {
  static const _keyIdentidade = 'fen_reg_identidade';
  static const _keyToken = 'fen_reg_token';
  static const _keyUltimaValidacao = 'fen_reg_ultima_validacao';
  static const _keyRespostaJson = 'fen_reg_rg_json';

  static const int _diasParaRevalidar = 7;

  static Uri _montarUri(String identidade, String token) {
    return Uri.https(
      'seac.serracode.dev.br',
      '/api/2',
      {
        'p': '1',
        'u': identidade,
        't': token,
      },
    );
  }

  /// Chamado na abertura do app após a SplashScreen
  static Future<StatusAcesso> verificarAcessoInicial() async {
    final prefs = await SharedPreferences.getInstance();
    final identidade = prefs.getString(_keyIdentidade) ?? '';
    final token = prefs.getString(_keyToken) ?? '';
    final ultimaValMs = prefs.getInt(_keyUltimaValidacao) ?? 0;

    if (identidade.isEmpty || token.isEmpty) {
      return StatusAcesso.precisaRegistro;
    }

    final agoraMs = DateTime.now().millisecondsSinceEpoch;
    final diasPassados = ultimaValMs > 0
        ? (agoraMs - ultimaValMs) / (1000 * 60 * 60 * 24)
        : 9999.0;

    if (diasPassados < _diasParaRevalidar) {
      return StatusAcesso.liberado;
    }

    // Passaram 7 dias ou mais -> exige reconexão com o servidor
    return _validarNoServidor(identidade: identidade, token: token);
  }

  /// Chamado ao clicar em "Enviar" na tela de registro
  static Future<StatusAcesso> registrarEValidar({
    required String identidade,
    required String token,
  }) {
    return _validarNoServidor(identidade: identidade, token: token);
  }

  static Future<StatusAcesso> _validarNoServidor({
    required String identidade,
    required String token,
  }) async {
    try {
      final resposta = await http
          .get(_montarUri(identidade, token))
          .timeout(const Duration(seconds: 10));

      if (resposta.statusCode != 200) {
        return StatusAcesso.erroConexao;
      }

      final dados = jsonDecode(resposta.body);
      if (dados is Map && dados['status'] == 'valid') {
        final prefs = await SharedPreferences.getInstance();
        await _salvarLocalmente(
          prefs: prefs,
          identidade: identidade,
          token: token,
          timestampMs: DateTime.now().millisecondsSinceEpoch,
          respostaJson: resposta.body,
        );
        return StatusAcesso.liberado;
      }

      return StatusAcesso.aguardandoLiberacao;
    } on FormatException {
      return StatusAcesso.erroConexao;
    } catch (_) {
      return StatusAcesso.erroConexao;
    }
  }

  static Future<void> _salvarLocalmente({
    required SharedPreferences prefs,
    required String identidade,
    required String token,
    required int timestampMs,
    required String respostaJson,
  }) async {
    await prefs.setString(_keyIdentidade, identidade);
    await prefs.setString(_keyToken, token);
    await prefs.setInt(_keyUltimaValidacao, timestampMs);
    await prefs.setString(_keyRespostaJson, respostaJson);
  }

  /// Útil para testes durante o desenvolvimento
  static Future<void> limparRegistro() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyIdentidade);
    await prefs.remove(_keyToken);
    await prefs.remove(_keyUltimaValidacao);
    await prefs.remove(_keyRespostaJson);
  }
}