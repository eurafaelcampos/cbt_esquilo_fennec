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
            final largura = constraints.maxWidth;
            final tipo = ResponsivoCbt.tipoTela(largura);
            final margemBarra = ResponsivoCbt.margemExternaBarra(largura);
            final paddingHorizontal =
                ResponsivoCbt.paddingHorizontalPagina(largura);

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  children: [
                    SizedBox(height: tipo == TipoTelaCbt.mobile ? 6 : 12),
                    _buildCabecalho(tipo, margemBarra),
                    Expanded(
                      child: scrollable
                          ? SingleChildScrollView(
                              padding: EdgeInsets.symmetric(
                                horizontal: paddingHorizontal,
                                vertical: tipo == TipoTelaCbt.mobile ? 16 : 24,
                              ),
                              child: child,
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: paddingHorizontal,
                                vertical: tipo == TipoTelaCbt.mobile ? 12 : 20,
                              ),
                              child: child,
                            ),
                    ),
                    if (botoesRodape != null && botoesRodape!.isNotEmpty) ...[
                      _buildRodape(tipo, margemBarra),
                      SizedBox(height: tipo == TipoTelaCbt.mobile ? 6 : 12),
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
      TipoTelaCbt.mobile => 48.0,
      TipoTelaCbt.tablet => 64.0,
      TipoTelaCbt.desktop => 76.0,
    };

    final tamanhoTitulo = switch (tipo) {
      TipoTelaCbt.mobile => 18.0,
      TipoTelaCbt.tablet => 24.0,
      TipoTelaCbt.desktop => 30.0,
    };

    final tamanhoSubtitulo = switch (tipo) {
      TipoTelaCbt.mobile => 12.5,
      TipoTelaCbt.tablet => 14.5,
      TipoTelaCbt.desktop => 16.0,
    };

    final alturaFaixaGrena = subtitulo != null
        ? (tipo == TipoTelaCbt.mobile ? 18.0 : 22.0)
        : (tipo == TipoTelaCbt.mobile ? 12.0 : 18.0);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: margemBarra),
      decoration: BoxDecoration(
        color: azulCbt,
        border: exibirFaixaGrena
            ? const Border(
                bottom: BorderSide(color: douradoAvEx, width: 2.5),
              )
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
                  SizedBox(height: tipo == TipoTelaCbt.mobile ? 8 : 12),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: tipo == TipoTelaCbt.mobile ? 12 : 20,
              vertical: tipo == TipoTelaCbt.mobile ? 8 : 10,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/brasao_ciavex.png',
                  height: alturaBrasao,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: tipo == TipoTelaCbt.mobile ? 12 : 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'CBT Esquilo/Fennec AvEx',
                        maxLines: 2,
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
                            left: tipo == TipoTelaCbt.mobile ? 6 : 24,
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
        horizontal: tipo == TipoTelaCbt.mobile ? 12 : 24,
        vertical: 6,
      ),
      decoration: const BoxDecoration(
        color: azulCbt,
        border: Border(
          top: BorderSide(color: douradoAvEx, width: 2.5),
          bottom: BorderSide(color: douradoAvEx, width: 2.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: alinhamentoRodape,
        children: botoesRodape!,
      ),
    );
  }
}