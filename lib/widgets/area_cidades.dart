// lib/widgets/area_cidades.dart

// AreaCidades é responsável por exibir a GRADE de cidades.
// Ela recebe a lista de cidades e o número de colunas,
// e usa GridView.builder para construir os cards dinamicamente.

import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  final List<CidadeClima> cidades;   // Lista de cidades que vai mostrar
  final int colunas;                  // Quantas colunas o grid deve ter
  final bool isTablet;               // Para mostrar botão de 7 dias (Regra 4)
  final bool isMobile;               // Para mostrar card em destaque (Desafio 5)

  const AreaCidades({
    super.key,
    required this.cidades,
    required this.colunas,
    required this.isTablet,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Desafio 5: "Cidade em destaque" aparece SOMENTE no celular
        if (isMobile) ...[
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF1E88E5)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1565C0).withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const Text('🏆', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 12),
                const Expanded(
                  // Expanded faz o texto ocupar o espaço restante da Row
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cidade em Destaque',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Belo Horizonte — 28°C ☀️',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],

        // Regra 4: botão "Ver previsão para 7 dias" aparece SOMENTE no tablet
        if (isTablet) ...[
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_month),
              label: const Text('Ver previsão para 7 dias'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1565C0),
                side: const BorderSide(color: Color(0xFF1565C0)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        // GridView.builder: constrói o grid sob demanda (só cria o que está visível)
        // É mais eficiente que GridView(children: [...]) porque não cria tudo de uma vez
        GridView.builder(
          // shrinkWrap: o GridView "encolhe" para o tamanho do conteúdo
          // Necessário quando o GridView está dentro de uma Column ou ListView
          shrinkWrap: true,

          // NeverScrollableScrollPhysics: desativa o scroll INTERNO do GridView
          // O scroll vai ser controlado pelo SingleChildScrollView pai
          physics: const NeverScrollableScrollPhysics(),

          // SliverGridDelegateWithFixedCrossAxisCount: define quantas colunas o grid tem
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: colunas,  // Número de colunas (muda por dispositivo)
            crossAxisSpacing: 12,     // Espaço HORIZONTAL entre os cards
            mainAxisSpacing: 12,      // Espaço VERTICAL entre os cards
            childAspectRatio: 0.75,   // Proporção largura/altura de cada item
          ),

          itemCount: cidades.length, // Quantos itens tem na lista

          // itemBuilder: chamado para CADA item do grid
          // O parâmetro 'index' é o índice do item atual (0, 1, 2...)
          itemBuilder: (context, index) {
            return CidadeCard(cidade: cidades[index]);
          },
        ),
      ],
    );
  }
}