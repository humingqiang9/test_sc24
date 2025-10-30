# Definición de la variable para el nombre del ejecutable
EXECUTABLE_NAME = my_program

# Ejemplo de objetivo que usa la variable
build:
	@echo "Compilando $(EXECUTABLE_NAME)"
	# Aquí iría el comando real de compilación, por ejemplo:
	# gcc -o $(EXECUTABLE_NAME) main.c

clean:
	@echo "Limpiando..."
	# rm -f $(EXECUTABLE_NAME)

.PHONY: build clean