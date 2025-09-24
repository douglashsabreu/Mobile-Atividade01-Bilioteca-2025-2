import 'produto.dart';

class Biblioteca {
  final List<Produto> _acervo = [];
  final Map<String, Produto> _produtosEmprestados = {};

  void adicionarProduto(Produto produto) {
    _acervo.add(produto);
  }

  void listarAcervo() {
    for (final produto in _acervo) {
      produto.exibirDetalhes();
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

  Produto? _encontrarProdutoNoAcervo(String titulo) {
    for (final produto in _acervo) {
      if (produto.titulo == titulo) {
        return produto;
      }
    }
    return null;
  }
}
