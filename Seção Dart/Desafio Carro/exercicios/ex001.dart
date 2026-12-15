class Pessoa{
  String nome;
  int idade;

  Pessoa(this.nome, this.idade);

  apresentar() {
    return 'Olá, meu nome é $nome e tenho $idade anos\n';
  }
}

class Produto{
  String nome;
  double preco;

  Produto({required this.nome, required this.preco});

  dadosProduto(){
    return 'Produto: $nome. Preço: R\$$preco\n';
  }
}

class Lampada{
  bool ligada = false;

  ligar(){
    ligada = true;
  }

  desligar(){
    ligada = false;
  }
}

class Retangulo{
  double largura;
  double altura;

  Retangulo(this.largura, this.altura);

  calcularArea(){
    return largura * altura;
  }
}

class Contador{
  int valor = 0;

  incrementar(){
    valor += 1;
    return 'Incremento de 1. Contador: $valor';
  }

  decrementar(){
    valor -= 1;
    return 'Decremento de 1. Contador: $valor';
  }

  resetar(){
    valor = 0;
    return 'Valor zerado. Contador: $valor';
  }
}

class Ponto{
  double x;
  double y;

  Ponto(this.x, this.y);
  Ponto.origem() : x = 0, y = 0;
}

class Livro{
  String titulo;
  String autor;

  Livro(this.titulo, this.autor);
}

main() {
  Pessoa pessoa = Pessoa('Lucas', 18);
  print(pessoa.apresentar());
  Produto produto1 = Produto(nome: 'Escova', preco: 15.90);
  print(produto1.dadosProduto()); 
  Lampada lampada = Lampada(); 
  print('Lampada: ${lampada.ligada ? "Ligada" : "Desligada"}\n'); 
  lampada.ligar(); 
  print('Lampada: ${lampada.ligada ? "Ligada" : "Desligada"}\n'); 
  Retangulo retangulo = Retangulo(10, 15);
  print('Área do Retangulo: ${retangulo.calcularArea()}\n');
  Contador contador = Contador();
  print(contador.incrementar());
  print(contador.incrementar());
  print(contador.incrementar());
  print(contador.decrementar());
  print(contador.resetar()+ '\n');
  Ponto ponto1 = Ponto(2, 4);
  print('Ponto 1: X: ${ponto1.x}, Y: ${ponto1.y}');
  Ponto ponto2 = Ponto.origem();
  print('Ponto 2 (Origem): X: ${ponto2.x}, Y: ${ponto2.y}\n');

  List<Livro> livros = [];
  Livro livro1 = Livro('Sitio do Pica Pau Amarelo', 'Monteiro Lobato');
  Livro livro2 = Livro('Moonwalker', 'Michael Jackson');
  Livro livro3 = Livro('Memórias Póstumas de Brás Cubas', 'Machado de Assis');
  livros.add(livro1);
  livros.add(livro2);
  livros.add(livro3);

  for(Livro livro in livros){
    print('Título: ${livro.titulo}. Autor: ${livro.autor}');
  }
} 