import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';

class BotaoCbt extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final double largura;
  final double altura;

  const BotaoCbt({
    super.key,
    required this.texto,
    required this.onPressed,
    this.largura = 260,
    this.altura = 44,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: largura,
      height: altura,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFDCDCDC),
          foregroundColor: AppColors.textoEscuro,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: const BorderSide(
              color: AppColors.destaqueLaranja,
              width: 1.5,
            ),
          ),
        ),
        child: Text(
          texto,
          style: const TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            color: AppColors.textoEscuro,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}