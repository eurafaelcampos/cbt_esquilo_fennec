import 'package:flutter/material.dart';
import '../widgets/icone_nav_cbt.dart';

class TutorialScreen extends StatelessWidget {
  final VoidCallback onVoltar;

  const TutorialScreen({
    super.key,
    required this.onVoltar,
  });

  static const Color _azulCbt = Color(0xFF144C74);
  static const Color _grenaAvEx = Color(0xFF6B1D2F);
  static const Color _douradoAvEx = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    final itensTutorial = <_ItemTutorial>[
      _ItemTutorial(
        icone: const IconeNavCbt(
          child: Text(
            'Menu\nPrincipal',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              height: 1.05,
            ),
          ),
        ),
        descricao: 'Botão que chama o Menu Principal do aplicativo.',
      ),
      _ItemTutorial(
        icone: const IconeNavCbt(
          child: Text(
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
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Icon(Icons.arrow_back, color: Colors.white, size: 28),
        ),
        descricao: 'Botão Voltar, volta ao assunto anterior.',
      ),
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Icon(Icons.arrow_forward, color: Colors.white, size: 28),
        ),
        descricao: 'Botão Avançar, segue para o próximo assunto.',
      ),
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Text(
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
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Text(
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
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Icon(Icons.volume_up, color: Colors.white, size: 26),
        ),
        descricao:
            'Botão Som Ativado, pressione-o para alternar entre ativado e desativado. Desabilitado nesta versão.',
      ),
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Icon(Icons.volume_off, color: Colors.white, size: 26),
        ),
        descricao:
            'Botão Som Desativado, pressione-o para alternar entre ativado e desativado. Desabilitado nesta versão.',
      ),
      const _ItemTutorial(
        icone: IconeNavCbt(
          child: Text(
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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 24,
                    ),
                    child: Column(
                      children: itensTutorial
                          .map((item) => _buildLinhaItem(item))
                          .toList(),
                    ),
                  ),
                ),
                _buildRodape(),
                const SizedBox(height: 12),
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
      decoration: const BoxDecoration(
        color: _azulCbt,
        border: Border(
          bottom: BorderSide(color: _douradoAvEx, width: 2.5),
        ),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Faixa decorativa grená com filetes dourados
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(height: 1.5, color: _douradoAvEx),
                Container(height: 18, color: _grenaAvEx),
                Container(height: 1.5, color: _douradoAvEx),
                const SizedBox(height: 14),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
          ),
        ],
      ),
    );
  }

  Widget _buildLinhaItem(_ItemTutorial item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          item.icone,
          const SizedBox(width: 24),
          Expanded(
            child: Text(
              item.descricao,
              style: const TextStyle(
                color: Color(0xFF1F1F1F),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRodape() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: const BoxDecoration(
        color: _azulCbt,
        border: Border(
          top: BorderSide(color: _douradoAvEx, width: 2.5),
          bottom: BorderSide(color: _douradoAvEx, width: 2.5),
        ),
      ),
      child: Row(
        children: [
          IconeNavCbt(
            tamanho: 48,
            onTap: onVoltar,
            child: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 26,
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