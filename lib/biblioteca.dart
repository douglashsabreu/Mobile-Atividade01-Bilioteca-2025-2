import 'dart:io';
import 'produto.dart';

class Biblioteca {
  final List<Produto> _acervo = [];
  final Map<String, Produto> _produtosEmprestados = {};

  void adicionarProduto(Produto produto) {
    _acervo.add(produto);
  }

  bool acervoEstaVazio() {
    return _acervo.isEmpty;
  }

  bool produtosEmprestadosEstaVazio() {
    return _produtosEmprestados.isEmpty;
  }

  void listarAcervo() {
    if (_acervo.isEmpty) {
      print('Acervo vazio.');
      return;
    }
    for (int i = 0; i < _acervo.length; i++) {
      stdout.write('${i + 1}. ');
      _acervo[i].exibirDetalhes();
    }
  }

  void emprestarProduto(String titulo, String nomeUsuario) {
    final produto = _encontrarProdutoNoAcervo(titulo);
    if (produto != null) {
      _acervo.remove(produto);
      _produtosEmprestados[titulo] = produto;
      print('Produto "$titulo" emprestado para $nomeUsuario.');
    } else {
      print('Produto "$titulo" não encontrado no acervo ou já foi emprestado.');
    }
  }

  void emprestarProdutoPorIndice(int indice, String nomeUsuario) {
    if (indice < 1 || indice > _acervo.length) {
      print('Índice inválido. Digite um número entre 1 e ${_acervo.length}.');
      return;
    }
    final produto = _acervo[indice - 1];
    _acervo.removeAt(indice - 1);
    _produtosEmprestados[produto.titulo] = produto;
    print('Produto "${produto.titulo}" emprestado para $nomeUsuario.');
  }

  void devolverProduto(String titulo) {
    final produto = _produtosEmprestados[titulo];
    if (produto != null) {
      _produtosEmprestados.remove(titulo);
      _acervo.add(produto);
      print('Produto "$titulo" devolvido com sucesso.');
    } else {
      print('Produto "$titulo" não está emprestado.');
    }
  }

  void listarProdutosEmprestados() {
    if (_produtosEmprestados.isEmpty) {
      print('Nenhum produto emprestado.');
      return;
    }
    print('Produtos emprestados:');
    int indice = 1;
    for (final entry in _produtosEmprestados.entries) {
      stdout.write('$indice. ');
      entry.value.exibirDetalhes();
      indice++;
    }
  }

  void devolverProdutoPorIndice(int indice) {
    if (_produtosEmprestados.isEmpty) {
      print('Nenhum produto emprestado.');
      return;
    }
    if (indice < 1 || indice > _produtosEmprestados.length) {
      print('Índice inválido. Digite um número entre 1 e ${_produtosEmprestados.length}.');
      return;
    }
    final titulo = _produtosEmprestados.keys.elementAt(indice - 1);
    final produto = _produtosEmprestados[titulo]!;
    _produtosEmprestados.remove(titulo);
    _acervo.add(produto);
    print('Produto "${produto.titulo}" devolvido com sucesso.');
  }

  Produto? _encontrarProdutoNoAcervo(String titulo) {
    for (final produto in _acervo) {
      if (produto.titulo == titulo) {
        return produto;
      }
    }
    return null;
  }
}
