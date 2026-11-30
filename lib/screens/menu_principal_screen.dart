import 'package:flutter/material.dart';
import '../models/capitulo_cbt.dart';
import '../widgets/botao_capitulo_cbt.dart';

class MenuPrincipalScreen extends StatelessWidget {
  final ValueChanged<CapituloCbt> onSelecionarCapitulo;

  const MenuPrincipalScreen({
    super.key,
    required this.onSelecionarCapitulo,
  });

  static const Color _azulCbt = Color(0xFF144C74);

  @override
  Widget build(BuildContext context) {
    final colunaEsquerda = capitulosCbt.sublist(0, 11);
    final colunaDireita = capitulosCbt.sublist(11, 22);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              children: [
                const SizedBox(height: 12),
                _buildCabecalho(),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isTelaLarga = constraints.maxWidth >= 720;

                      return SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: isTelaLarga ? 56 : 24,
                          vertical: 28,
                        ),
                        child: isTelaLarga
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _buildColunaCapitulos(colunaEsquerda),
                                  ),
                                  const SizedBox(width: 48),
                                  Expanded(
                                    child: _buildColunaCapitulos(colunaDireita),
                                  ),
                                ],
                              )
                            : _buildColunaCapitulos(capitulosCbt),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCabecalho() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: _azulCbt,
      child: Row(
        children: [
          Image.asset(
            'assets/images/brasao_ciavex.png',
            height: 76,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 24),
          const Expanded(
            child: Text(
              'CBT Esquilo/Fennec AvEx',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColunaCapitulos(List<CapituloCbt> lista) {
    return Column(
      children: [
        for (int i = 0; i < lista.length; i++) ...[
          BotaoCapituloCbt(
            texto: lista[i].rotuloCompleto,
            onTap: () => onSelecionarCapitulo(lista[i]),
          ),
          if (i < lista.length - 1) const SizedBox(height: 11),
        ],
      ],
    );
  }
}