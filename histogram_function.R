# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data, bins = 30, output_dir = ".") {
  # Carregar a biblioteca gráfica se necessário
  if (!require(graphics)) {
    stop("A biblioteca 'graphics' é necessária mas não pôde ser carregada.")
  }
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0(sample(c(0:9, letters, LETTERS), 12, replace = TRUE), collapse = "")
  output_file <- file.path(output_dir, paste0(random_name, ".png"))
  
  # Criar o histograma
  png(output_file, width = 800, height = 600)  # Definir o tamanho da imagem
  hist(data, 
       breaks = bins, 
       main = "Histograma", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black")
  dev.off()  # Fechar o dispositivo gráfico
  
  cat("Histograma salvo em:", output_file, "\n")
  return(output_file)
}

# Exemplo de uso:
# dados <- rnorm(1000)  # Gerar dados de exemplo
# generate_histogram(dados)