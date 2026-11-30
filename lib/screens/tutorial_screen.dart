import 'package:flutter/material.dart';
import '../utils/responsivo_cbt.dart';
import '../widgets/icone_nav_cbt.dart';
import '../widgets/scaffold_cbt.dart';

class TutorialScreen extends StatelessWidget {
  final VoidCallback onVoltar;

  const TutorialScreen({
    super.key,
    required this.onVoltar,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsivoCbt.isMobile(context);
    final tamanhoIcone = isMobile ? 46.0 : 56.0;

    final itensTutorial = <_ItemTutorial>[
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Text(
            'Menu\nPrincipal',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              height: 1.05,
            ),
          ),
        ),
        descricao: 'Botão que chama o Menu Principal do aplicativo.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Text(
            'Menu\nCapítulo',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              height: 1.05,
            ),
          ),
        ),
        descricao: 'Botão que chama o Menu do Capítulo em estudo.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
        ),
        descricao: 'Botão Voltar, volta ao assunto anterior.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Icon(Icons.arrow_forward, color: Colors.white, size: 28),
        ),
        descricao: 'Botão Avançar, segue para o próximo assunto.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Text(
            'i',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        descricao:
            'Botão Interatividade, pressione-o para ver onde está a interatividade no assunto em estudo.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Text(
            '?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        descricao:
            'Botão Ajuda, pressione-o para ver uma planilha com as abreviaturas usadas.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Icon(Icons.volume_up, color: Colors.white, size: 26),
        ),
        descricao:
            'Botão Som Ativado, pressione-o para alternar entre ativado e desativado. Desabilitado nesta versão.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Icon(Icons.volume_off, color: Colors.white, size: 26),
        ),
        descricao:
            'Botão Som Desativado, pressione-o para alternar entre ativado e desativado. Desabilitado nesta versão.',
      ),
      _ItemTutorial(
        icone: IconeNavCbt(
          tamanho: tamanhoIcone,
          child: const Text(
            'RA',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        descricao:
            'Botão Realidade Aumentada disponível. Utilize o aplicativo CBT EsqFennec AvEx RA.',
      ),
    ];

    return ScaffoldCbt(
      botoesRodape: [
        IconeNavCbt(
          tamanho: isMobile ? 44 : 48,
          onTap: onVoltar,
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 26),
        ),
      ],
      child: Column(
        children: itensTutorial
            .map((item) => _buildLinhaItem(item, isMobile))
            .toList(),
      ),
    );
  }

  Widget _buildLinhaItem(_ItemTutorial item, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          item.icone,
          SizedBox(width: isMobile ? 14 : 24),
          Expanded(
            child: Text(
              item.descricao,
              style: TextStyle(
                color: const Color(0xFF1F1F1F),
                fontSize: isMobile ? 14 : 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemTutorial {
  final Widget icone;
  final String descricao;

  const _ItemTutorial({
    required this.icone,
    required this.descricao,
  });
}