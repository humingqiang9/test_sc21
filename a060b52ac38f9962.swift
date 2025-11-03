// Enum Swift com casos associados
enum Resultado {
    case sucesso(String)
    case falha(String, Int) // mensagem de erro e código
    case carregando(Progresso)
}

enum Progresso {
    case iniciando
    case andamento(Int) // porcentagem completa
    case concluido
}

// Exemplo de uso
let resultado1 = Resultado.sucesso("Operação concluída com sucesso!")
let resultado2 = Resultado.falha("Erro de conexão", 404)
let resultado3 = Resultado.carregando(.andamento(50))

print(resultado1)
print(resultado2)
print(resultado3)