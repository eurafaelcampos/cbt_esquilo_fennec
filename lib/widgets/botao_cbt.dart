import 'package:flutter/material.dart';
import 'package:cbt_esquilo_fennec/theme/app_theme.dart';
import 'package:cbt_esquilo_fennec/utils/responsivo_cbt.dart';

class BotaoCbt extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final double? largura;
  final double? altura;

  const BotaoCbt({
    super.key,
    required this.texto,
    required this.onPressed,
    this.largura,
    this.altura,
  });

  @override
  Widget build(BuildContext context) {
    final isCompacto = ResponsivoCbt.isCompacto(context);
    final larguraEfetiva = largura ?? (isCompacto ? 175.0 : 260.0);
    final alturaEfetiva = altura ?? (isCompacto ? 38.0 : 44.0);
    final tamanhoFonte = isCompacto ? 16.5 : 20.0;

    return SizedBox(
      width: larguraEfetiva,
      height: alturaEfetiva,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFDCDCDC),
          foregroundColor: AppColors.textoEscuro,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 12),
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
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            color: AppColors.textoEscuro,
            fontSize: tamanhoFonte,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
