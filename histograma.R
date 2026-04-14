# Função para gerar histograma e salvar em arquivo com nome aleatório
gerar_histograma <- function(dados = NULL, nome_arquivo = NULL, ...) {
  # Se nenhum dado for fornecido, gera dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(1000)
  }
  
  # Se nenhum nome de arquivo for fornecido, gera um nome aleatório
  if (is.null(nome_arquivo)) {
    nome_aleatorio <- paste0("histograma_", sample(letters, 6, replace = TRUE), collapse = "")
    nome_arquivo <- paste0(nome_aleatorio, ".png")
  }
  
  # Cria o histograma e salva em arquivo
  png(nome_arquivo, width = 800, height = 600)
  hist(dados, main = "Histograma", xlab = "Valores", col = "lightblue", border = "white", ...)
  dev.off()
  
  # Retorna o nome do arquivo criado
  message("Histograma salvo em: ", nome_arquivo)
  return(nome_arquivo)
}

# Exemplo de uso:
# gerar_histograma()
# gerar_histograma(rnorm(500, mean = 50, sd = 10))
# gerar_histograma(dados = rpois(1000, lambda = 5), col = "lightgreen")
