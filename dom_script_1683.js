// Script JavaScript para manipulação do DOM
// Este script altera o texto de um elemento HTML

// Aguarda o carregamento completo do DOM
document.addEventListener('DOMContentLoaded', function() {
    // Seleciona o elemento pelo ID
    const elemento = document.getElementById('meuElemento');
    
    // Verifica se o elemento existe
    if (elemento) {
        // Altera o texto do elemento
        elemento.textContent = 'Texto alterado via JavaScript!';
        
        // Também pode usar innerText ou innerHTML
        // elemento.innerText = 'Novo texto';
        // elemento.innerHTML = '<strong>Texto em negrito</strong>';
        
        console.log('Texto do elemento alterado com sucesso!');
    } else {
        console.error('Elemento não encontrado!');
    }
});

// Função alternativa para alterar texto de múltiplos elementos
function alterarTextoElementos(seletor, novoTexto) {
    const elementos = document.querySelectorAll(seletor);
    
    elementos.forEach(function(elemento) {
        elemento.textContent = novoTexto;
    });
    
    console.log(`${elementos.length} elemento(s) atualizado(s)!`);
}
