import 'package:flutter/material.dart';

enum TipoTelaCbt { mobile, tablet, desktop }

class ResponsivoCbt {
  static const double breakpointMobile = 600;
  static const double breakpointTablet = 1024;

  static TipoTelaCbt tipoTela(double largura) {
    if (largura < breakpointMobile) return TipoTelaCbt.mobile;
    if (largura < breakpointTablet) return TipoTelaCbt.tablet;
    return TipoTelaCbt.desktop;
  }

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < breakpointMobile;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= breakpointMobile && w < breakpointTablet;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= breakpointTablet;

  static double paddingHorizontalPagina(double largura) {
    if (largura < breakpointMobile) return 16;
    if (largura < breakpointTablet) return 32;
    return 48;
  }

  static double margemExternaBarra(double largura) {
    return largura < breakpointMobile ? 8 : 16;
  }
}