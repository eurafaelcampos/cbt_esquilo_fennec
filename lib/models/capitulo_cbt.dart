class CapituloCbt {
  final int numero;
  final String titulo;

  const CapituloCbt({
    required this.numero,
    required this.titulo,
  });

  String get numeroFormatado => numero.toString().padLeft(2, '0');

  String get rotuloCompleto => '$numeroFormatado - $titulo';
}

const List<CapituloCbt> capitulosCbt = [
  CapituloCbt(numero: 1, titulo: 'Apresentação'),
  CapituloCbt(numero: 2, titulo: 'Documentação técnica'),
  CapituloCbt(numero: 3, titulo: 'Estrutura'),
  CapituloCbt(numero: 4, titulo: 'Trem de pouso'),
  CapituloCbt(numero: 5, titulo: 'Transmissão principal'),
  CapituloCbt(numero: 6, titulo: 'Rotor principal'),
  CapituloCbt(numero: 7, titulo: 'Acionamento do rotor de cauda'),
  CapituloCbt(numero: 8, titulo: 'Rotor de cauda'),
  CapituloCbt(numero: 9, titulo: 'Comando dos rotores'),
  CapituloCbt(numero: 10, titulo: 'Sistema elétrico'),
  CapituloCbt(numero: 11, titulo: 'Sistema de combustível'),
  CapituloCbt(numero: 12, titulo: 'Sistema hidráulico'),
  CapituloCbt(numero: 13, titulo: 'Indicação de operação dos sistemas'),
  CapituloCbt(numero: 14, titulo: 'Instrumentos de backup'),
  CapituloCbt(numero: 15, titulo: 'Sistema de rádio navegação'),
  CapituloCbt(numero: 16, titulo: 'Sistema de rádio comunicação'),
  CapituloCbt(numero: 17, titulo: 'Piloto automático'),
  CapituloCbt(numero: 18, titulo: 'Iluminação interna e externa'),
  CapituloCbt(numero: 19, titulo: 'Equipamentos e adaptações diversas'),
  CapituloCbt(numero: 20, titulo: 'Instalação do motor'),
  CapituloCbt(numero: 21, titulo: 'Dispositivos anti-vibratórios'),
  CapituloCbt(numero: 22, titulo: 'Sobre'),
];