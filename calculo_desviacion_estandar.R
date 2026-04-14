# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio

calcular_desviacion_estandar <- function(vector) {
  # Calcular la desviación estándar
  desviacion <- sd(vector, na.rm = TRUE)
  
  # Generar un nombre de archivo aleatorio
  nombre_aleatorio <- paste0("resultado_", paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = ""), ".RData")
  
  # Guardar el resultado en un archivo
  save(desviacion, file = nombre_aleatorio)
  
  # Imprimir mensaje de confirmación
  cat("Desviación estándar calculada:", desviacion, "\n")
  cat("Resultado guardado en el archivo:", nombre_aleatorio, "\n")
  
  # Retornar el valor de la desviación estándar
  return(desviacion)
}

# Ejemplo de uso:
# datos <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# calcular_desviacion_estandar(datos)
