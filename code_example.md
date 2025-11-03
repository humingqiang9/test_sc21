# Exemplos de Blocos de Código com Sintaxe Destacada

Aqui estão alguns exemplos de blocos de código com sintaxe destacada em diferentes linguagens de programação:

## Python

```python
def hello_world():
    """
    Função que imprime uma saudação
    """
    print("Olá, mundo!")
    for i in range(5):
        print(f"Número: {i}")

# Chamando a função
hello_world()
```

## JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

// Exemplo de uso
const number = 5;
console.log(`O fatorial de ${number} é ${factorial(number)}`);
```

## HTML

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo HTML</title>
</head>
<body>
    <h1>Este é um exemplo de HTML</h1>
    <p>Este é um parágrafo de exemplo.</p>
    <ul>
        <li>Item 1</li>
        <li>Item 2</li>
        <li>Item 3</li>
    </ul>
</body>
</html>
```

## CSS

```css
/* Estilos para o cabeçalho */
h1 {
    color: #333;
    font-family: Arial, sans-serif;
    text-align: center;
    margin-top: 20px;
}

/* Estilos para parágrafos */
p {
    font-size: 16px;
    line-height: 1.5;
    margin: 10px 0;
}

/* Estilos para listas */
ul {
    list-style-type: disc;
    margin-left: 20px;
}

li {
    margin: 5px 0;
}
```

## C++

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numeros = {1, 2, 3, 4, 5};
    
    std::cout << "Números no vetor:" << std::endl;
    for (int num : numeros) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    return 0;
}
```

## Java

```java
import java.util.ArrayList;
import java.util.List;

public class ExemploJava {
    public static void main(String[] args) {
        List<String> frutas = new ArrayList<>();
        frutas.add("maçã");
        frutas.add("banana");
        frutas.add("laranja");
        
        System.out.println("Frutas na lista:");
        for (String fruta : frutas) {
            System.out.println("- " + fruta);
        }
    }
}
```