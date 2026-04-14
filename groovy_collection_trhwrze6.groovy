// Closure para manipular coleções em Groovy

// Closure que recebe uma coleção e aplica operações
def collectionManipulator = { Collection col ->
    // Verifica se a coleção está vazia
    if (col.isEmpty()) {
        return "Coleção vazia"
    }
    
    // Aplica transformações e operações
    def result = [
        original: col,
        tamanho: col.size(),
        invertido: col.reverse(),
        ordenado: col.sort(),
        duplicados: col.unique(),
        somaNumeros: col.findAll { it instanceof Number }.sum() ?: 0,
        temNumerosPares: col.any { it instanceof Number && it % 2 == 0 },
        todosPositivos: col.findAll { it instanceof Number }.every { it > 0 } ?: true
    ]
    
    return result
}

// Exemplos de uso
def numeros = [5, 2, 8, 1, 9, 2, 4]
def misto = [3, "a", 7, "b", 1, "c"]
def vazia = []

println "=== Manipulação de Coleções ==="
println "\nNúmeros: ${numeros}"
println collectionManipulator(numeros)

println "\nMisto: ${misto}"
println collectionManipulator(misto)

println "\nVazia: ${vazia}"
println collectionManipulator(vazia)

// Closure para filtrar elementos
def filtrarPares = { Collection col ->
    col.findAll { it instanceof Number && it % 2 == 0 }
}

// Closure para mapear valores
def dobrarValores = { Collection col ->
    col.collect { it instanceof Number ? it * 2 : it }
}

println "\n=== Operações Específicas ==="
println "Pares de ${numeros}: ${filtrarPares(numeros)}"
println "Dobro de ${numeros}: ${dobrarValores(numeros)}"
