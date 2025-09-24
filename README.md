# Biblioteca Digital - Sistema de Gerenciamento

## 📚 Sobre o Projeto

Este projeto é a **Resolução da Atividade 01** da disciplina de **Desenvolvimento Mobile** da Pontifícia Universidade Católica de Campinas (PUC-Campinas).

O objetivo principal desta atividade é demonstrar como **organizar classes em arquivos separados em Dart**, aplicando os conceitos fundamentais de programação orientada a objetos: herança, polimorfismo, encapsulamento e abstração.

## 🎯 Objetivos de Aprendizado

- Aplicar conceitos de **Programação Orientada a Objetos (POO)**
- Demonstrar **herança** e **polimorfismo**
- Implementar **encapsulamento** de atributos
- Utilizar **classes abstratas** e métodos abstratos
- Organizar código em **arquivos separados** com imports apropriados
- Criar um **sistema de linha de comando** interativo

## 🏗️ Estrutura do Projeto

```
lib/
├── main.dart          # Arquivo principal com menu interativo
├── produto.dart       # Classe abstrata Produto (base)
├── livro.dart         # Classe Livro (herda de Produto)
├── revista.dart       # Classe Revista (herda de Produto)
└── biblioteca.dart    # Classe Biblioteca (gerencia acervo)
```

### 📁 Arquivos Principais

#### `produto.dart`
- Classe abstrata que define a estrutura base para todos os produtos da biblioteca
- Atributos: `titulo` e `ano`
- Método abstrato: `exibirDetalhes()`

#### `livro.dart`
- Herda da classe `Produto`
- Atributo encapsulado: `_autor` (privado)
- Getter público para acessar o autor
- Implementa `exibirDetalhes()` mostrando título, autor e ano

#### `revista.dart`
- Herda da classe `Produto`
- Atributo: `edicao` (número da edição)
- Implementa `exibirDetalhes()` mostrando título, edição e ano

#### `biblioteca.dart`
- Gerencia o acervo da biblioteca (`List<Produto>`)
- Controla empréstimos (`Map<String, Produto>`)
- Métodos: `adicionarProduto()`, `listarAcervo()`, `emprestarProduto()`, `devolverProduto()`

#### `main.dart`
- Interface de linha de comando interativa
- Menu com 4 opções: Listar, Emprestar, Devolver, Sair
- Inicializa biblioteca com produtos de exemplo

## 🚀 Como Executar

### Pré-requisitos

- [Dart SDK](https://dart.dev/get-dart) instalado
- Terminal/Console

### Execução

```bash
# Navegar para a pasta lib
cd lib

# Executar o programa
dart main.dart
```

## 📖 Funcionalidades

O sistema oferece um menu interativo com as seguintes opções:

1. **📋 Listar acervo** - Mostra todos os produtos disponíveis
2. **📖 Emprestar um produto** - Permite emprestar livros/revistas
3. **↩️ Devolver um produto** - Permite devolver produtos emprestados
4. **❌ Sair** - Encerra o programa

### Demonstração

```bash
=== Sistema de Gerenciamento de Biblioteca ===
1. Listar acervo
2. Emprestar um produto
3. Devolver um produto
4. Sair
Escolha uma opção: 1

--- Acervo da Biblioteca ---
Livro: O Senhor dos Anéis, Autor: J.R.R. Tolkien, Ano: 1954
Livro: Dom Casmurro, Autor: Machado de Assis, Ano: 1899
Revista: National Geographic, Edição: 150, Ano: 2023
Revista: Veja, Edição: 2750, Ano: 2023
```

## 🧪 Conceitos Demonstrados

### 🔒 Encapsulamento
- Atributo `_autor` na classe `Livro` é privado
- Acesso controlado através de getter público

### 📈 Herança
- `Livro` e `Revista` herdam de `Produto`
- Compartilham atributos `titulo` e `ano`
- Chamam construtor da classe pai com `super()`

### 🎭 Polimorfismo
- Método `exibirDetalhes()` implementado diferentemente em cada subclasse
- Chamada polimórfica no método `listarAcervo()` da `Biblioteca`

### 🔧 Abstração
- Classe `Produto` define contrato abstrato
- Método `_encontrarProdutoNoAcervo()` encapsula lógica de busca

## 📋 Enunciado da Atividade

O enunciado completo da atividade pode ser encontrado em:

[Como Organizar Classes em Arquivos Separados em Dart](https://gamma.app/embed/isl2mkdekxikro6)

## 👨‍💻 Tecnologias Utilizadas

- **Dart** - Linguagem de programação
- **Programação Orientada a Objetos** - Paradigma de desenvolvimento
- **Linha de Comando** - Interface de usuário

## 📄 Licença

Este projeto está sob a licença **MIT** - veja o arquivo [LICENSE](LICENSE) para detalhes.

---

**Desenvolvido por:** Douglas Abreu  
**Disciplina:** Desenvolvimento Mobile  
**Instituição:** Pontifícia Universidade Católica de Campinas (PUC-Campinas)  
**Período:** 2025/2
