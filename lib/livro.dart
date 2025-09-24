import 'produto.dart';

class Livro extends Produto {
  String _autor;

  Livro(String titulo, int ano, this._autor) : super(titulo, ano);

  String get autor => _autor;

  @override
  void exibirDetalhes() {
    print('Livro: $titulo, Autor: $autor, Ano: $ano');
  }
}
