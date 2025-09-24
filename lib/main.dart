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
        print('\n--- Acervo da Biblioteca ---');
        biblioteca.listarAcervo();
        if (biblioteca.acervoEstaVazio()) {
          break;
        }
        stdout.write('\nDigite o índice do produto para emprestar: ');
        final indiceStr = stdin.readLineSync() ?? '';
        final indice = int.tryParse(indiceStr);
        if (indice == null) {
          print('Índice inválido. Digite um número.');
          break;
        }
        stdout.write('Digite seu nome: ');
        final nomeUsuario = stdin.readLineSync() ?? '';
        biblioteca.emprestarProdutoPorIndice(indice, nomeUsuario);
        break;
      case '3':
        print('\n--- Produtos Emprestados ---');
        biblioteca.listarProdutosEmprestados();
        if (biblioteca.produtosEmprestadosEstaVazio()) {
          break;
        }
        stdout.write('\nDigite o índice do produto para devolver: ');
        final indiceDevolucaoStr = stdin.readLineSync() ?? '';
        final indiceDevolucao = int.tryParse(indiceDevolucaoStr);
        if (indiceDevolucao == null) {
          print('Índice inválido. Digite um número.');
          break;
        }
        biblioteca.devolverProdutoPorIndice(indiceDevolucao);
        break;
      case '4':
        print('Saindo do sistema...');
        return;
      default:
        print('Opção inválida. Tente novamente.');
    }
  }
}
