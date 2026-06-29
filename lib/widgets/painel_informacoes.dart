// lib/widgets/painel_informacoes.dart

// PainelInformacoes é o card de "Informações Extras".
// Em telas grandes (desktop) ele fica ao LADO da lista.
// Em telas pequenas (celular/tablet) ele fica EMBAIXO da lista.

import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  // Método auxiliar que cria cada linha de informação
  // Assim não precisamos repetir o mesmo código várias vezes
  Widget _linhaInfo(String label, String valor, IconData icone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Container colorido com o ícone
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF1565C0).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icone, size: 18, color: const Color(0xFF1565C0)),
          ),
          const SizedBox(width: 12),
          // Expanded: faz a coluna de texto ocupar o espaço restante da Row
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título do painel
          Row(
            children: [
              const Icon(Icons.info_outline, color: Color(0xFF1565C0), size: 20),
              const SizedBox(width: 8),
              const Text(
                'Informações Extras',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          // Subtítulo
          const Text(
            'Belo Horizonte, agora',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),

          const Divider(height: 24), // Linha separadora

          // Linhas de informação usando o método auxiliar
          _linhaInfo('Umidade', '65%', Icons.water_drop_outlined),
          _linhaInfo('Vento', '12 km/h', Icons.air),
          _linhaInfo('Sensação térmica', '30°C', Icons.thermostat),
          _linhaInfo('Nascer do sol', '06:10', Icons.wb_sunny_outlined),
          _linhaInfo('Pôr do sol', '17:45', Icons.nightlight_round),
          _linhaInfo('Índice UV', 'Alto (8)', Icons.wb_twilight),

          const Divider(height: 24),

          // Badge de atualização
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.check_circle_outline, size: 14, color: Color(0xFF388E3C)),
                SizedBox(width: 6),
                Text(
                  'Atualizado há 5 minutos',
                  style: TextStyle(fontSize: 12, color: Color(0xFF388E3C)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}