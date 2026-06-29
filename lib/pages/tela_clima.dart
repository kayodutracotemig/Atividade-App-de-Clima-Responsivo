// lib/pages/tela_clima.dart

// A PAGE (página) monta a tela completa.
// É aqui que usamos MediaQuery e LayoutBuilder para detectar o tamanho da tela
// e decidir como os widgets devem ser organizados.

import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery.of(context): acessa informações do dispositivo atual
    // .size.width: pega a LARGURA da tela em pixels lógicos
    final double largura = MediaQuery.of(context).size.width;

    // Definindo os breakpoints (pontos de quebra) de responsividade
    // Esses valores são convenções comuns para Flutter Web/Desktop
    final bool isMobile = largura < 600;
    final bool isTablet = largura >= 600 && largura < 900;
    final bool isDesktop = largura >= 900;

    // Texto descritivo do tipo de dispositivo (Regra 2)
    final String tipoDispositivo = isMobile
        ? 'Celular'
        : isTablet
            ? 'Tablet'
            : 'Desktop';

    // Regra 1: no celular exibir só 4 cidades; tablet e desktop exibem todas
    final List<CidadeClima> cidadesVisiveis =
        isMobile ? listaCidades.take(4).toList() : listaCidades;

    // Desafio 3: no desktop, 4 colunas em vez de 3
    // No tablet: 2 colunas. No celular: 1 coluna.
    final int numeroColunas = isMobile
        ? 1
        : isTablet
            ? 2
            : 4; // Desafio 3: desktop com 4 colunas

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SafeArea(
        // SafeArea: evita que o conteúdo fique atrás da barra de status do celular
        child: SingleChildScrollView(
          // SingleChildScrollView: permite scroll quando o conteúdo não cabe na tela
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 40 : 16, // Mais margem no desktop
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ─── BANNER PRINCIPAL ───────────────────────────────────────────
              // AspectRatio: força uma proporção fixa de largura:altura
              // 16/5 significa 16 partes de largura para 5 de altura
              AspectRatio(
                aspectRatio: 16 / 5,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      // LinearGradient: cor que transita de um lado para o outro
                      colors: [Color(0xFF0D47A1), Color(0xFF1E88E5)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1565C0).withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Círculos decorativos no fundo
                      Positioned(
                        right: -20,
                        top: -20,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.06),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 40,
                        bottom: -30,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.06),
                          ),
                        ),
                      ),

                      // Conteúdo central do banner
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // FittedBox: redimensiona o filho para caber no espaço disponível
                            // Assim o texto não transborda em telas pequenas
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: const Text(
                                '☀️ Clima Agora',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: const Text(
                                'Confira as condições do tempo em diversas cidades.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ─── REGRA 2: largura e tipo de dispositivo ──────────────────
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min, // Row só ocupa o espaço necessário
                  children: [
                    const Icon(Icons.monitor, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      'Largura atual: ${largura.toStringAsFixed(0)} px',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF616161)),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 1,
                      height: 14,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      isMobile
                          ? Icons.smartphone
                          : isTablet
                              ? Icons.tablet_mac
                              : Icons.computer,
                      size: 16,
                      color: const Color(0xFF1565C0),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Dispositivo: $tipoDispositivo',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF1565C0),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ─── REGRA 3: mensagem extra no desktop ──────────────────────
              // O operador "if" dentro de uma lista [...] é chamado de collection if
              // Ele adiciona o widget à lista SOMENTE se a condição for verdadeira
              if (isDesktop) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF90CAF9)),
                  ),
                  child: const Row(
                    children: [
                      Text('🌎', style: TextStyle(fontSize: 18)),
                      SizedBox(width: 8),
                      Text(
                        'Dados climáticos atualizados em tempo real.',
                        style: TextStyle(
                          color: Color(0xFF1565C0),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // ─── CATEGORIAS COM WRAP ─────────────────────────────────────
              const Text(
                'Categorias',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 12),

              // Wrap: posiciona os filhos em linha e quebra para a próxima linha
              // quando não há mais espaço — como um flex-wrap do CSS
              Wrap(
                spacing: 8,    // Espaço HORIZONTAL entre os chips
                runSpacing: 8, // Espaço VERTICAL quando quebra de linha
                children: const [
                  _CategoriaChip(label: 'Ensolarado', emoji: '☀️'),
                  _CategoriaChip(label: 'Chuvoso', emoji: '🌧️'),
                  _CategoriaChip(label: 'Frio', emoji: '🧥'),
                  _CategoriaChip(label: 'Quente', emoji: '🌡️'),
                  _CategoriaChip(label: 'Nublado', emoji: '⛅'),
                  _CategoriaChip(label: 'Vento Forte', emoji: '💨'),
                  _CategoriaChip(label: 'Tempestade', emoji: '⛈️'), // Desafio 4
                ],
              ),

              const SizedBox(height: 24),

              // ─── LISTA DE CIDADES + PAINEL ───────────────────────────────
              // Aqui está a principal lógica de responsividade de LAYOUT:
              // No desktop: Row (lado a lado)
              // No celular/tablet: Column (um embaixo do outro)
              if (isDesktop)
                // LayoutBuilder: fornece as constraints (restrições de tamanho)
                // do widget pai para que o filho possa se adaptar
                LayoutBuilder(
                  builder: (context, constraints) {
                    // constraints.maxWidth: largura máxima disponível para este widget
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Expanded: faz o widget ocupar TODO o espaço restante na Row
                        // "flex: 3" significa que este ocupa 3 partes do espaço total
                        Expanded(
                          flex: 3,
                          child: AreaCidades(
                            cidades: cidadesVisiveis,
                            colunas: numeroColunas,
                            isTablet: false,
                            isMobile: false,
                          ),
                        ),
                        const SizedBox(width: 24),
                        // O painel lateral ocupa 1 parte (menor)
                        const SizedBox(
                          width: 280,
                          child: PainelInformacoes(),
                        ),
                      ],
                    );
                  },
                )
              else
                // Celular e tablet: Column (lista em cima, painel embaixo)
                Column(
                  children: [
                    AreaCidades(
                      cidades: cidadesVisiveis,
                      colunas: numeroColunas,
                      isTablet: isTablet,
                      isMobile: isMobile,
                    ),
                    const SizedBox(height: 24),
                    const PainelInformacoes(),
                  ],
                ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── WIDGET AUXILIAR: chip de categoria ─────────────────────────────────────
// Criamos uma classe privada (com _) porque esse widget só é usado neste arquivo.
// Isso mantém o código organizado sem precisar de um arquivo separado.
class _CategoriaChip extends StatelessWidget {
  final String label;
  final String emoji;

  const _CategoriaChip({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF424242),
            ),
          ),
        ],
      ),
    );
  }
}