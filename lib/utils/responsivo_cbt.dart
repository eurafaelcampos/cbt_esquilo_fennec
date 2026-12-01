import 'package:flutter/material.dart';

enum TipoTelaCbt { mobilePaisagem, tabletPaisagem, desktop }

class ResponsivoCbt {
  static const double alturaLimiteMobile = 500;
  static const double larguraLimiteTablet = 1150;

  static TipoTelaCbt tipoTela(double largura, double altura) {
    if (altura < alturaLimiteMobile) {
      return TipoTelaCbt.mobilePaisagem;
    }
    if (largura < larguraLimiteTablet) {
      return TipoTelaCbt.tabletPaisagem;
    }
    return TipoTelaCbt.desktop;
  }

  static TipoTelaCbt tipoDeContexto(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return tipoTela(size.width, size.height);
  }

  /// Retorna true em telas paisagem com altura reduzida (ex.: smartphones)
  static bool isCompacto(BuildContext context) =>
      MediaQuery.sizeOf(context).height < alturaLimiteMobile;

  static double paddingHorizontalPagina(TipoTelaCbt tipo) {
    return switch (tipo) {
      TipoTelaCbt.mobilePaisagem => 24,
      TipoTelaCbt.tabletPaisagem => 36,
      TipoTelaCbt.desktop => 48,
    };
  }

  static double paddingVerticalPagina(TipoTelaCbt tipo) {
    return switch (tipo) {
      TipoTelaCbt.mobilePaisagem => 10,
      TipoTelaCbt.tabletPaisagem => 18,
      TipoTelaCbt.desktop => 24,
    };
  }

  static double margemExternaBarra(TipoTelaCbt tipo) {
    return tipo == TipoTelaCbt.mobilePaisagem ? 8 : 16;
  }
}
