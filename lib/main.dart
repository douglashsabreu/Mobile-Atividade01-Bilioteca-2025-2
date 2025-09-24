import 'dart:io';
import 'biblioteca.dart';
import 'livro.dart';
import 'revista.dart';

void main() {
  final biblioteca = Biblioteca();

  biblioteca.adicionarProduto(Livro('O Senhor dos Anéis', 1954, 'J.R.R. Tolkien'));
  biblioteca.adicionarProduto(Livro('Dom Casmurro', 1899, 'Machado de Assis'));
  biblioteca.adicionarProduto(Revista('National Geographic', 2023, 150));
  biblioteca.adicionarProduto(Revista('Veja', 2023, 2750));

  while (true) {
    print('\n=== Sistema de Gerenciamento de Biblioteca ===');
    print('1. Listar acervo');
    print('2. Emprestar um produto');
    print('3. Devolver um produto');
    print('4. Sair');
    stdout.write('Escolha uma opção: ');

    final opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        print('\n--- Acervo da Biblioteca ---');
        biblioteca.listarAcervo();
        break;
      case '2':
        stdout.write('Digite o título do produto: ');
        final titulo = stdin.readLineSync() ?? '';
        stdout.write('Digite seu nome: ');
        final nomeUsuario = stdin.readLineSync() ?? '';
        biblioteca.emprestarProduto(titulo, nomeUsuario);
        break;
      case '3':
        stdout.write('Digite o título do produto: ');
        final tituloDevolucao = stdin.readLineSync() ?? '';
        biblioteca.devolverProduto(tituloDevolucao);
        break;
      case '4':
        print('Saindo do sistema...');
        return;
      default:
        print('Opção inválida. Tente novamente.');
    }
  }
}
