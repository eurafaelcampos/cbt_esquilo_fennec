import 'package:flutter/material.dart';

import '../utils/responsivo_cbt.dart';

class ScaffoldCbt extends StatelessWidget {
  final String? subtitulo;
  final bool exibirFaixaGrena;
  final Widget child;
  final List<Widget>? botoesRodape;
  final MainAxisAlignment alinhamentoRodape;
  final double maxWidth;
  final bool scrollable;

  const ScaffoldCbt({
    super.key,
    this.subtitulo,
    this.exibirFaixaGrena = true,
    required this.child,
    this.botoesRodape,
    this.alinhamentoRodape = MainAxisAlignment.start,
    this.maxWidth = 1140,
    this.scrollable = true,
  });

  static const Color azulCbt = Color(0xFF144C74);
  static const Color grenaAvEx = Color(0xFF6B1D2F);
  static const Color douradoAvEx = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final tipo = ResponsivoCbt.tipoTela(
              constraints.maxWidth,
              constraints.maxHeight,
            );
            final margemBarra = ResponsivoCbt.margemExternaBarra(tipo);
            final paddingHorizontal = ResponsivoCbt.paddingHorizontalPagina(
              tipo,
            );
            final paddingVertical = ResponsivoCbt.paddingVerticalPagina(tipo);
            final espacoExterno = tipo == TipoTelaCbt.mobilePaisagem
                ? 4.0
                : 12.0;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  children: [
                    SizedBox(height: espacoExterno),
                    _buildCabecalho(tipo, margemBarra),
                    Expanded(
                      child: scrollable
                          ? SingleChildScrollView(
                              padding: EdgeInsets.symmetric(
                                horizontal: paddingHorizontal,
                                vertical: paddingVertical,
                              ),
                              child: child,
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: paddingHorizontal,
                                vertical: paddingVertical,
                              ),
                              child: child,
                            ),
                    ),
                    if (botoesRodape != null && botoesRodape!.isNotEmpty) ...[
                      _buildRodape(tipo, margemBarra),
                      SizedBox(height: espacoExterno),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCabecalho(TipoTelaCbt tipo, double margemBarra) {
    final alturaBrasao = switch (tipo) {
      TipoTelaCbt.mobilePaisagem => 44.0,
      TipoTelaCbt.tabletPaisagem => 62.0,
      TipoTelaCbt.desktop => 76.0,
    };

    final tamanhoTitulo = switch (tipo) {
      TipoTelaCbt.mobilePaisagem => 20.0,
      TipoTelaCbt.tabletPaisagem => 25.0,
      TipoTelaCbt.desktop => 30.0,
    };

    final tamanhoSubtitulo = switch (tipo) {
      TipoTelaCbt.mobilePaisagem => 13.0,
      TipoTelaCbt.tabletPaisagem => 14.5,
      TipoTelaCbt.desktop => 16.0,
    };

    final alturaFaixaGrena = subtitulo != null
        ? (tipo == TipoTelaCbt.mobilePaisagem ? 16.0 : 22.0)
        : (tipo == TipoTelaCbt.mobilePaisagem ? 10.0 : 18.0);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: margemBarra),
      decoration: BoxDecoration(
        color: azulCbt,
        border: exibirFaixaGrena
            ? const Border(bottom: BorderSide(color: douradoAvEx, width: 2.5))
            : null,
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          if (exibirFaixaGrena)
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(height: 1.5, color: douradoAvEx),
                  Container(height: alturaFaixaGrena, color: grenaAvEx),
                  Container(height: 1.5, color: douradoAvEx),
                  SizedBox(height: tipo == TipoTelaCbt.mobilePaisagem ? 6 : 12),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: tipo == TipoTelaCbt.mobilePaisagem ? 14 : 20,
              vertical: tipo == TipoTelaCbt.mobilePaisagem ? 6 : 10,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/brasao_ciavex.png',
                  height: alturaBrasao,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: tipo == TipoTelaCbt.mobilePaisagem ? 14 : 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'CBT Esquilo/Fennec AvEx',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: tamanhoTitulo,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3,
                        ),
                      ),
                      if (subtitulo != null) ...[
                        const SizedBox(height: 2),
                        Padding(
                          padding: EdgeInsets.only(
                            left: tipo == TipoTelaCbt.mobilePaisagem ? 10 : 24,
                          ),
                          child: Text(
                            subtitulo!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: tamanhoSubtitulo,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRodape(TipoTelaCbt tipo, double margemBarra) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: margemBarra),
      padding: EdgeInsets.symmetric(
        horizontal: tipo == TipoTelaCbt.mobilePaisagem ? 14 : 24,
        vertical: tipo == TipoTelaCbt.mobilePaisagem ? 4 : 6,
      ),
      decoration: const BoxDecoration(
        color: azulCbt,
        border: Border(
          top: BorderSide(color: douradoAvEx, width: 2.5),
          bottom: BorderSide(color: douradoAvEx, width: 2.5),
        ),
      ),
      child: Row(mainAxisAlignment: alinhamentoRodape, children: botoesRodape!),
    );
  }
}
