import 'package:flutter/material.dart';
import '../utils/responsivo_cbt.dart';
import '../widgets/icone_nav_cbt.dart';
import '../widgets/scaffold_cbt.dart';

class SobreScreen extends StatelessWidget {
  final VoidCallback onMenuPrincipal;

  const SobreScreen({
    super.key,
    required this.onMenuPrincipal,
  });

  static const Color _azulCbt = Color(0xFF144C74);
  static const Color _laranjaAvEx = Color(0xFFF39C12);

  static const List<_MilitarProjeto> _militaresEsquerda = [
    _MilitarProjeto(postoGraduacao: 'Maj', nomeGuerra: 'Moraes'),
    _MilitarProjeto(postoGraduacao: 'Ten', nomeGuerra: 'Pitthan'),
    _MilitarProjeto(postoGraduacao: '1º Sgt', nomeGuerra: 'Acioli'),
  ];

  static const List<_MilitarProjeto> _militaresDireita = [
    _MilitarProjeto(postoGraduacao: '2º Sgt', nomeGuerra: 'Rafael Campos'),
    _MilitarProjeto(postoGraduacao: '2º Sgt', nomeGuerra: 'Deyvison'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsivoCbt.isMobile(context);

    return ScaffoldCbt(
      subtitulo: 'Cap 22-Sobre',
      alinhamentoRodape: MainAxisAlignment.end,
      botoesRodape: [
        IconeNavCbt(
          tamanho: isMobile ? 44 : 48,
          onTap: onMenuPrincipal,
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
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildInfoInstitucional(isMobile),
          SizedBox(height: isMobile ? 14 : 18),
          Center(child: _buildLogoSeac(isMobile)),
          SizedBox(height: isMobile ? 14 : 18),
          const Text(
            'Participaram deste projeto, os seguintes militares:',
            style: TextStyle(
              color: Color(0xFF1F1F1F),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          _buildQuadroMilitares(isMobile),
          SizedBox(height: isMobile ? 14 : 18),
          const Center(
            child: Text(
              'Versão 3.3.0 - 30 de Novembro de 2026',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF1F1F1F),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoInstitucional(bool isMobile) {
    final estiloTexto = TextStyle(
      color: const Color(0xFF1F1F1F),
      fontSize: isMobile ? 13.5 : 14.5,
      height: 1.4,
      fontWeight: FontWeight.w500,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Este software foi desenvolvido pela Seção de Ensino Assistido por Computador, seção integrante do Centro de Instrução de Aviação do Exército.',
          style: estiloTexto,
        ),
        Text('Telefone contato: (11) 3278-4415', style: estiloTexto),
        Text('Email: seac@ciavex.eb.mil.br', style: estiloTexto),
      ],
    );
  }

  Widget _buildLogoSeac(bool isMobile) {
    final tamanho = isMobile ? 115.0 : 150.0;

    return Image.asset(
      'assets/images/logo_seac.png',
      height: tamanho,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: tamanho,
          height: tamanho,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [Color(0xFF2980B9), _azulCbt],
              center: Alignment(-0.2, -0.3),
            ),
            border: Border.all(color: _azulCbt, width: 3),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'SEAC',
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 24 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuadroMilitares(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 24,
        vertical: isMobile ? 14 : 18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _laranjaAvEx, width: 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 520) {
            return _buildColunaMilitares([
              ..._militaresEsquerda,
              ..._militaresDireita,
            ]);
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildColunaMilitares(_militaresEsquerda)),
              const SizedBox(width: 32),
              Expanded(child: _buildColunaMilitares(_militaresDireita)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildColunaMilitares(List<_MilitarProjeto> lista) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < lista.length; i++) ...[
          Text.rich(
            TextSpan(
              style: const TextStyle(
                color: Color(0xFF1A1A1A),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              children: [
                TextSpan(text: '${lista[i].postoGraduacao} '),
                TextSpan(
                  text: lista[i].nomeGuerra,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          if (i < lista.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _MilitarProjeto {
  final String postoGraduacao;
  final String nomeGuerra;

  const _MilitarProjeto({
    required this.postoGraduacao,
    required this.nomeGuerra,
  });
}