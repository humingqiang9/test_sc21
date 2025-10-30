class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.cidade});

  // Construtor nomeado adicional
  Pessoa.nomeIdade(this.nome, this.idade) : cidade = 'Não informada';

  // Outro construtor nomeado
  Pessoa.anonimo() : nome = 'Anônimo', idade = 0, cidade = 'Desconhecida';

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, cidade: $cidade)';
  }
}

void main() {
  // Exemplos de uso dos construtores nomeados
  var pessoa1 = Pessoa(nome: 'João', idade: 30, cidade: 'São Paulo');
  var pessoa2 = Pessoa.nomeIdade('Maria', 25);
  var pessoa3 = Pessoa.anonimo();

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}