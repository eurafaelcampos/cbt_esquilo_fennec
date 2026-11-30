import 'package:flutter/material.dart';
import '../models/capitulo_cbt.dart';
import '../widgets/botao_capitulo_cbt.dart';
import '../widgets/scaffold_cbt.dart';

class MenuPrincipalScreen extends StatelessWidget {
  final ValueChanged<CapituloCbt> onSelecionarCapitulo;

  const MenuPrincipalScreen({
    super.key,
    required this.onSelecionarCapitulo,
  });

  @override
  Widget build(BuildContext context) {
    final colunaEsquerda = capitulosCbt.sublist(0, 11);
    final colunaDireita = capitulosCbt.sublist(11, 22);

    return ScaffoldCbt(
      exibirFaixaGrena: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isTelaLarga = constraints.maxWidth >= 680;

          if (!isTelaLarga) {
            return _buildGradeMobile();
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildColunaCapitulos(colunaEsquerda)),
              const SizedBox(width: 40),
              Expanded(child: _buildColunaCapitulos(colunaDireita)),
            ],
          );
        },
      ),
    );
  }

  /// Grade 3 colunas x 7 linhas (Capítulos 01 a 21) + botão 22 - Sobre abaixo
  Widget _buildGradeMobile() {
    final gradeCapitulos = capitulosCbt.sublist(0, 21);
    final capituloSobre = capitulosCbt[21];

    return Column(
      children: [
        for (int linha = 0; linha < 7; linha++) ...[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int coluna = 0; coluna < 3; coluna++) ...[
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final cap = gradeCapitulos[linha * 3 + coluna];
                        return BotaoCapituloCbt.grade(
                          numero: cap.numeroFormatado,
                          titulo: cap.titulo,
                          onTap: () => onSelecionarCapitulo(cap),
                        );
                      },
                    ),
                  ),
                  if (coluna < 2) const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        BotaoCapituloCbt.numeroDestaque(
          numero: capituloSobre.numeroFormatado,
          titulo: capituloSobre.titulo,
          centralizado: true,
          onTap: () => onSelecionarCapitulo(capituloSobre),
        ),
      ],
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