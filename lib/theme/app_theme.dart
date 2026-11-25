import 'package:flutter/material.dart';

class AppColors {
  static const Color fundoPrincipal = Color(0xFF144C74);
  static const Color destaqueLaranja = Color(0xFFF39C12);
  static const Color botaoCinza = Color(0xFF666666);
  static const Color botaoDesabilitado = Color(0xFF555555);
  static const Color textoClaro = Colors.white;
  static const Color textoEscuro = Colors.black;
  static const Color alerta = Color(0xFFFFD166);
}

class AppTextStyles {
  // Troque null pelo nome da fonte quando adicionar os arquivos .ttf (ex: 'Verdana' ou 'Inter')
  static const String? fontFamily = 'IBMPlexSans';

  // Título principal no topo das telas (ex: "CBT Esquilo/Fennec AvEx")
  static const TextStyle tituloApp = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 36,
    fontWeight: FontWeight.w500,
    shadows: [
      Shadow(
        offset: Offset(1.5, 1.5),
        blurRadius: 2,
        color: Colors.black45,
      ),
    ],
  );

  // Títulos de seções ou módulos internos
  static const TextStyle tituloSecao = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  // Textos de orientação / subtítulos
  static const TextStyle subtitulo = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 20,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );

  // Rótulos acima de campos (ex: "Identidade", "Token")
  static const TextStyle label = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 18,
    fontWeight: FontWeight.w400,
  );

  // Texto corrido de explicações técnicas
  static const TextStyle corpo = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 16,
    height: 1.4,
  );

  // Texto digitado dentro dos campos brancos
  static const TextStyle campoTexto = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoEscuro,
    fontSize: 16,
  );

  // Texto padrão dos botões
  static const TextStyle botao = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textoClaro,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  // Mensagens de aviso ou erro de validação
  static const TextStyle alerta = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.alerta,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
}

class AppTheme {
  static ThemeData get tema {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: AppColors.fundoPrincipal,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.botaoCinza,
          foregroundColor: AppColors.textoClaro,
          disabledBackgroundColor: AppColors.botaoDesabilitado,
          elevation: 0,
          textStyle: AppTextStyles.botao,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3),
            side: const BorderSide(
              color: AppColors.destaqueLaranja,
              width: 2,
            ),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.black, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.black, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: AppColors.destaqueLaranja, width: 1.5),
        ),
      ),
    );
  }
}