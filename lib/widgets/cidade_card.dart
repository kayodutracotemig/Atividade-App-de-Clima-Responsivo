// lib/widgets/cidade_card.dart

// Um WIDGET é uma parte reutilizável da interface.
// O CidadeCard recebe um objeto CidadeClima e sabe como desenhá-lo na tela.
// Toda vez que o Flutter quiser mostrar uma cidade, ele usa esse widget.

import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  // "final" significa que essa propriedade não muda depois de criada.
  // O widget recebe os dados por parâmetro — não os inventa sozinho.
  final CidadeClima cidade;

  const CidadeCard({super.key, required this.cidade});

  // Retorna uma cor de fundo baseada na condição climática
  Color _corDoClima(String condicao) {
    switch (condicao) {
      case 'Ensolarado':
        return const Color(0xFFFFF8E1); // Amarelo bem suave
      case 'Chuvoso':
        return const Color(0xFFE3F2FD); // Azul claro
      case 'Frio':
        return const Color(0xFFE8EAF6); // Azul/roxo frio
      case 'Quente':
        return const Color(0xFFFFEBEE); // Vermelho suave
      case 'Nublado':
        return const Color(0xFFF5F5F5); // Cinza neutro
      case 'Vento Forte':
        return const Color(0xFFE0F7FA); // Ciano suave
      case 'Tempestade':
        return const Color(0xFFEDE7F6); // Roxo escuro suave
      default:
        return const Color(0xFFFFFFFF);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Card é um widget do Material Design que cria uma "caixinha" com sombra
    return Card(
      color: _corDoClima(cidade.condicao),
      elevation: 3, // Sombra embaixo do card
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // Cantos arredondados
      ),
      child: Column(
        // crossAxisAlignment: alinha os filhos horizontalmente dentro da Column
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Desafio 2: imagem da cidade com Image.network()
          ClipRRect(
            // ClipRRect corta os cantos da imagem para combinar com o card
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: AspectRatio(
              // AspectRatio força a imagem a ter proporção 16:9 (largura:altura)
              // Isso evita que a imagem fique distorcida em tamanhos diferentes
              aspectRatio: 16 / 9,
              child: Image.network(
                cidade.imagemUrl,
                fit: BoxFit.cover, // Preenche o espaço sem distorcer
                // loadingBuilder: exibido enquanto a imagem carrega
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
                // errorBuilder: exibido se a imagem falhar ao carregar
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                  );
                },
              ),
            ),
          ),

          // Padding: espaçamento interno do card
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nome da cidade
                Text(
                  cidade.nome,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),

                const SizedBox(height: 8), // Espaço vertical entre widgets

                // Linha com ícone + temperatura
                Row(
                  children: [
                    Text(cidade.icone, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 8),
                    Text(
                      '${cidade.temperatura.toStringAsFixed(0)}°C',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // Condição climática como "chip" (etiqueta)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white70),
                  ),
                  child: Text(
                    cidade.condicao,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF424242),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Botão "Ver detalhes" — usa SizedBox para ocupar toda a largura
                SizedBox(
                  width: double.infinity, // Botão ocupa toda a largura disponível
                  child: ElevatedButton(
                    onPressed: () {
                      // SnackBar: mensagem temporária que aparece embaixo da tela
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Detalhes de ${cidade.nome} em breve!'),
                          duration: const Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1565C0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Ver detalhes', style: TextStyle(fontSize: 13)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}