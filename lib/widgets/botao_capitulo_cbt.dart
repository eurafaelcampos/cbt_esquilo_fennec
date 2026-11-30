import 'package:flutter/material.dart';

class BotaoCapituloCbt extends StatelessWidget {
  final String? texto;
  final String? numero;
  final String? titulo;
  final bool centralizado;
  final bool isGrade;
  final VoidCallback onTap;

  const BotaoCapituloCbt({
    super.key,
    required String this.texto,
    this.centralizado = false,
    required this.onTap,
  })  : numero = null,
        titulo = null,
        isGrade = false;

  const BotaoCapituloCbt.numeroDestaque({
    super.key,
    required String this.numero,
    required String this.titulo,
    this.centralizado = false,
    required this.onTap,
  })  : texto = null,
        isGrade = false;

  const BotaoCapituloCbt.grade({
    super.key,
    required String this.numero,
    required String this.titulo,
    required this.onTap,
  })  : texto = null,
        centralizado = true,
        isGrade = true;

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
              horizontal: isGrade ? 6 : 14,
              vertical: isGrade ? 8 : 9,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              border: Border.all(
                color: const Color(0xFFB5B1A4),
                width: 1,
              ),
            ),
            alignment: centralizado ? Alignment.center : Alignment.centerLeft,
            child: isGrade ? _buildConteudoGrade() : _buildConteudoLinha(),
          ),
        ),
      ),
    );
  }

  Widget _buildConteudoLinha() {
    if (numero != null && titulo != null) {
      return Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: numero!,
              style: const TextStyle(
                color: Color(0xFF144C74),
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: ' - $titulo',
              style: const TextStyle(
                color: Color(0xFF1A1A1A),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: centralizado ? TextAlign.center : TextAlign.start,
      );
    }

    return Text(
      texto!,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: centralizado ? TextAlign.center : TextAlign.start,
      style: const TextStyle(
        color: Color(0xFF1A1A1A),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildConteudoGrade() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          numero!,
          style: const TextStyle(
            color: Color(0xFF144C74),
            fontSize: 13,
            fontWeight: FontWeight.w700,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          titulo!,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 11,
            fontWeight: FontWeight.w500,
            height: 1.15,
          ),
        ),
      ],
    );
  }
}