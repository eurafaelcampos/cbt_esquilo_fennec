import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';
import 'package:cbt_esquilo_fennec/widgets/botao_cbt.dart';

class PrivacidadeScreen extends StatefulWidget {
  final VoidCallback onConcordo;

  const PrivacidadeScreen({super.key, required this.onConcordo});

  @override
  State<PrivacidadeScreen> createState() => _PrivacidadeScreenState();
}

class _PrivacidadeScreenState extends State<PrivacidadeScreen> {
  final _scrollController = ScrollController();

  static const String _textoPolitica = '''
1. Informações gerais
Esta Política de Privacidade descreve como os dados pessoais dos usuários do aplicativo são tratados, total ou parcialmente, de forma automatizada ou manual. Tem como objetivo esclarecer os tipos de dados coletados, os motivos da coleta e como o usuário pode gerenciar ou excluir essas informações. Esta política está em conformidade com o Marco Civil da Internet (Lei 12.965/2014), a LGPD (Lei 13.853/2019) e o Regulamento Geral sobre a Proteção de Dados (RGPD - UE 2016/679).

2. Direitos do usuário
O aplicativo cumpre as normas da LGPD e do RGPD, respeitando os princípios da licitude, transparência, limitação de finalidades, minimização, exatidão, limitação de conservação, integridade e confidencialidade. O usuário tem direito de confirmação, acesso, retificação, eliminação, limitação de tratamento, oposição, portabilidade e de não ser submetido a decisões automatizadas. Para exercer esses direitos, o usuário deve enviar um pedido por e-mail para comsoc@ciavex.eb.mil.br ou por correio ao Comando de Aviação do Exército, com nome, CPF/CNPJ, e-mail, o direito a ser exercido, data e assinatura.

3. Dever de não fornecer dados de terceiros
Durante o uso do aplicativo, o usuário deve fornecer apenas seus próprios dados pessoais, nunca os de terceiros.

4. Tipo de dados coletados
Não serão coletados dados sensíveis como origem racial, opiniões políticas, crenças religiosas, dados genéticos, biométricos, de saúde, vida sexual ou condenações penais. O tratamento dos dados ocorre com base no consentimento do usuário ou nas hipóteses previstas em lei, como cumprimento de obrigação legal, estudos por órgãos de pesquisa, execução de contrato, entre outros. Os dados são utilizados para facilitar e cumprir solicitações feitas pelo usuário. Não haverá tratamento para finalidades não previstas sem prévia comunicação. Os dados podem ser conservados em algumas hipóteses legais, e não são compartilhados com terceiros.

5. Finalidades e bases legais para o tratamento dos dados
As finalidades e respectivas bases legais utilizadas no tratamento de dados pessoais são:
- Execução de solicitações do usuário: Execução de contrato (Art. 7º, V, LGPD)
- Segurança e prevenção a fraudes: Legítimo interesse (Art. 7º, IX, LGPD)
- Cumprimento de obrigação legal: Obrigação legal (Art. 7º, II, LGPD)

6. Retenção dos dados
Os dados pessoais poderão ser armazenados mesmo após a conclusão do tratamento, quando necessários para cumprimento de obrigations legais, uso exclusivo do controlador com anonimização, ou em estudos por órgãos de pesquisa.

7. Uso de cookies e tecnologias similares
O aplicativo poderá utilizar tecnologias como cookies ou identificadores anônimos para melhorar a experiência do usuário, armazenar preferências e gerar estatísticas de uso. O usuário pode configurar seu dispositivo para desativar essas tecnologias, ciente de que isso pode afetar o desempenho do aplicativo.

8. Responsável e encarregado pelo tratamento dos dados
O Comando de Aviação do Exército é o responsável e o encarregado pela proteção de dados pessoais. Contato: comsoc@ciavex.eb.mil.br | Estrada Municipal dos Remédios, 2135 – Itaim, Taubaté/SP.

9. Segurança no tratamento dos dados pessoais do usuário
O aplicativo adota medidas técnicas e organizacionais para proteger os dados pessoais contra acessos não autorizados, perdas ou alterações. Não se responsabiliza por culpa exclusiva de terceiros ou do próprio usuário. Em caso de violação que represente risco aos direitos do usuário, haverá comunicação em tempo razoável.

10. Relatório de impacto à proteção de dados (RIPD)
Quando aplicável, será elaborado um Relatório de Impacto à Proteção de Dados Pessoais, conforme previsto no Art. 38 da LGPD, visando mapear riscos e propor medidas mitigadoras.

11. Alterações nesta política
Esta política pode ser modificada a qualquer momento para se adequar a mudanças no aplicativo ou à legislação. O usuário será informado sobre alterações relevantes e, ao continuar utilizando o serviço, demonstra concordância com as novas normas.
''';

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
              TipoTelaCbt.mobilePaisagem => 22.0,
              TipoTelaCbt.tabletPaisagem => 30.0,
              TipoTelaCbt.desktop => 36.0,
            };

            final tamanhoSecao = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 15.0,
              TipoTelaCbt.tabletPaisagem => 20.0,
              TipoTelaCbt.desktop => 24.0,
            };

            final tamanhoTextoPolitica = switch (tipo) {
              TipoTelaCbt.mobilePaisagem => 13.5,
              TipoTelaCbt.tabletPaisagem => 14.5,
              TipoTelaCbt.desktop => 15.0,
            };

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: isCompacto ? 8 : 20,
                  ),
                  child: Column(
                    children: [
                      Text(
                        'CBT Esquilo/Fennec AvEx',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.tituloApp.copyWith(
                          fontSize: tamanhoTitulo,
                        ),
                      ),
                      SizedBox(height: isCompacto ? 2 : 8),
                      Text(
                        'POLÍTICA DE PRIVACIDADE',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.tituloSecao.copyWith(
                          fontSize: tamanhoSecao,
                        ),
                      ),
                      SizedBox(height: isCompacto ? 8 : 16),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black, width: 1),
                          ),
                          child: Scrollbar(
                            controller: _scrollController,
                            thumbVisibility: true,
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              padding: EdgeInsets.all(isCompacto ? 12 : 16),
                              child: Text(
                                _textoPolitica,
                                style: TextStyle(
                                  fontFamily: AppTextStyles.fontFamily,
                                  color: AppColors.textoEscuro,
                                  fontSize: tamanhoTextoPolitica,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: isCompacto ? 10 : 18),
                      BotaoCbt(texto: 'Concordo', onPressed: widget.onConcordo),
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
