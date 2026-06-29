// lib/models/cidade_clima.dart

// O MODEL é onde ficam os dados puros da aplicação.
// Ele não sabe nada sobre visual — só representa o que é uma "cidade com clima".
// Isso é o princípio de separação de responsabilidades.

class CidadeClima {
  final String nome;         // Nome da cidade
  final double temperatura;  // Temperatura em graus Celsius
  final String condicao;     // Descrição textual do clima (ex: "Ensolarado")
  final String icone;        // Emoji usado como ícone visual
  final String imagemUrl;    // URL de imagem da cidade (Desafio 2)

  // Constructor: define como criar um CidadeClima passando todos os dados
  const CidadeClima({
    required this.nome,
    required this.temperatura,
    required this.condicao,
    required this.icone,
    required this.imagemUrl,
  });
}

// Lista global de cidades — ficou no model porque são dados, não lógica de UI.
// Inclui 10 cidades (6 obrigatórias + 4 do Desafio 1).
final List<CidadeClima> listaCidades = [
  CidadeClima(
    nome: 'Belo Horizonte',
    temperatura: 28,
    condicao: 'Ensolarado',
    icone: '☀️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/08/Pampulha_BH.jpg/1280px-Pampulha_BH.jpg',
  ),
  CidadeClima(
    nome: 'Curitiba',
    temperatura: 17,
    condicao: 'Chuvoso',
    icone: '🌧️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8a/Curitiba_-_panoramio_%281%29.jpg/1280px-Curitiba_-_panoramio_%281%29.jpg',
  ),
  CidadeClima(
    nome: 'São Paulo',
    temperatura: 22,
    condicao: 'Nublado',
    icone: '⛅',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/S%C3%A3o_Paulo_-_Skyscrapers_and_Avenida_Paulista_%2831362428360%29.jpg/1280px-S%C3%A3o_Paulo_-_Skyscrapers_and_Avenida_Paulista_%2831362428360%29.jpg',
  ),
  CidadeClima(
    nome: 'Rio de Janeiro',
    temperatura: 32,
    condicao: 'Quente',
    icone: '🌡️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6c/Rio01.jpg/1280px-Rio01.jpg',
  ),
  CidadeClima(
    nome: 'Fortaleza',
    temperatura: 35,
    condicao: 'Vento Forte',
    icone: '💨',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Praia_de_Iracema_Fortaleza.jpg/1280px-Praia_de_Iracema_Fortaleza.jpg',
  ),
  CidadeClima(
    nome: 'Gramado',
    temperatura: 12,
    condicao: 'Frio',
    icone: '🧥',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d7/Gramado_RS.jpg/1280px-Gramado_RS.jpg',
  ),
  // Desafio 1: mais 4 cidades
  CidadeClima(
    nome: 'Manaus',
    temperatura: 34,
    condicao: 'Tempestade',  // Desafio 4: nova categoria
    icone: '⛈️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Aerial_view_of_Manaus%2C_Brazil.jpg/1280px-Aerial_view_of_Manaus%2C_Brazil.jpg',
  ),
  CidadeClima(
    nome: 'Salvador',
    temperatura: 30,
    condicao: 'Ensolarado',
    icone: '☀️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Pelourinho-Salvador-Bahia-Brasil.jpg/1280px-Pelourinho-Salvador-Bahia-Brasil.jpg',
  ),
  CidadeClima(
    nome: 'Florianópolis',
    temperatura: 24,
    condicao: 'Nublado',
    icone: '⛅',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Florianopolis_-_Santa_Catarina.jpg/1280px-Florianopolis_-_Santa_Catarina.jpg',
  ),
  CidadeClima(
    nome: 'Recife',
    temperatura: 31,
    condicao: 'Quente',
    icone: '🌡️',
    imagemUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/49/Recife_panoramic.jpg/1280px-Recife_panoramic.jpg',
  ),
];