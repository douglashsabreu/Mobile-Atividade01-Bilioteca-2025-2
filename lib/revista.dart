import 'produto.dart';

class Revista extends Produto {
  int edicao;

  Revista(String titulo, int ano, this.edicao) : super(titulo, ano);

  @override
  void exibirDetalhes() {
    print('Revista: $titulo, Edição: $edicao, Ano: $ano');
  }
}
