% Bucle en MATLAB para calcular la suma de una serie
% y guardar el resultado en un archivo con nombre aleatorio

% Definir el número de términos de la serie
n = 100;

% Inicializar la suma
suma = 0;

% Calcular la suma de la serie (por ejemplo, la serie 1/i^2)
for i = 1:n
    suma = suma + 1/(i^2);
end

% Generar un nombre de archivo aleatorio
nombre_archivo = ['resultado_', num2str(randi(10000)), '.txt'];

% Abrir el archivo para escribir
fid = fopen(nombre_archivo, 'w');

% Escribir el resultado en el archivo
fprintf(fid, 'La suma de la serie es: %f\n', suma);

% Cerrar el archivo
fclose(fid);

% Mostrar mensaje en la consola
fprintf('La suma de la serie se ha guardado en el archivo: %s\n', nombre_archivo);