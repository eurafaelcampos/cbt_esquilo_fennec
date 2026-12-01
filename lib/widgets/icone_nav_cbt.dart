import 'package:flutter/material.dart';

class IconeNavCbt extends StatelessWidget {
  final Widget child;
  final double tamanho;
  final VoidCallback? onTap;

  const IconeNavCbt({
    super.key,
    required this.child,
    this.tamanho = 56,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const azulCbt = Color(0xFF144C74);
    const douradoCbt = Color(0xFFD4AF37);

    final conteudoCirculo = Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: azulCbt.withValues(alpha: 0.9), width: 1),
      ),
      padding: EdgeInsets.all(tamanho * 0.07),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: azulCbt,
          border: Border.all(color: Colors.white, width: 2.0),
          boxShadow: const [BoxShadow(color: douradoCbt, spreadRadius: 0.8)],
        ),
        padding: const EdgeInsets.all(3),
        alignment: Alignment.center,
        child: FittedBox(fit: BoxFit.scaleDown, child: child),
      ),
    );

    return Material(
      color: azulCbt,
      borderRadius: BorderRadius.circular(4),
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? conteudoCirculo
          : InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(4),
              splashColor: Colors.white.withValues(alpha: 0.24),
              highlightColor: Colors.white.withValues(alpha: 0.12),
              child: conteudoCirculo,
            ),
    );
  }
}
