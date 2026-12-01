import 'package:flutter/material.dart';

import '../models/capitulo_cbt.dart';
import '../utils/responsivo_cbt.dart';
import '../widgets/botao_capitulo_cbt.dart';
import '../widgets/scaffold_cbt.dart';

class MenuPrincipalScreen extends StatelessWidget {
  final ValueChanged<CapituloCbt> onSelecionarCapitulo;

  const MenuPrincipalScreen({super.key, required this.onSelecionarCapitulo});

  @override
  Widget build(BuildContext context) {
    final colunaEsquerda = capitulosCbt.sublist(0, 11);
    final colunaDireita = capitulosCbt.sublist(11, 22);
    final isCompacto = ResponsivoCbt.isCompacto(context);

    return ScaffoldCbt(
      exibirFaixaGrena: false,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildColunaCapitulos(colunaEsquerda, isCompacto)),
          SizedBox(width: isCompacto ? 20 : 40),
          Expanded(child: _buildColunaCapitulos(colunaDireita, isCompacto)),
        ],
      ),
    );
  }

  Widget _buildColunaCapitulos(List<CapituloCbt> lista, bool isCompacto) {
    return Column(
      children: [
        for (int i = 0; i < lista.length; i++) ...[
          BotaoCapituloCbt(
            texto: lista[i].rotuloCompleto,
            compacto: isCompacto,
            onTap: () => onSelecionarCapitulo(lista[i]),
          ),
          if (i < lista.length - 1) SizedBox(height: isCompacto ? 6 : 11),
        ],
      ],
    );
  }
}
