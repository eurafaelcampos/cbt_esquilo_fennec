import 'package:flutter/material.dart';

class BotaoCapituloCbt extends StatelessWidget {
  final String texto;
  final bool centralizado;
  final bool compacto;
  final VoidCallback onTap;

  const BotaoCapituloCbt({
    super.key,
    required this.texto,
    this.centralizado = false,
    this.compacto = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFA8997E),
            offset: Offset(0, 2.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: const Color(0xFFE3E1DA),
        borderRadius: BorderRadius.circular(3),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(3),
          hoverColor: const Color(0xFFD6D3C9),
          splashColor: const Color(0xFF144C74).withValues(alpha: 0.12),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: compacto ? 10 : 14,
              vertical: compacto ? 6 : 9,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              border: Border.all(color: const Color(0xFFB5B1A4), width: 1),
            ),
            alignment: centralizado ? Alignment.center : Alignment.centerLeft,
            child: Text(
              texto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: centralizado ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                color: const Color(0xFF1A1A1A),
                fontSize: compacto ? 13.5 : 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
