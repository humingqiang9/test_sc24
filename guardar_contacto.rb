#!/usr/bin/env ruby

require 'json'

# Información de contacto como hash
contacto = {
  nombre: "Juan Pérez",
  telefono: "123-456-7890",
  email: "juan.perez@example.com",
  direccion: "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
nombre_archivo = "contacto_#{rand(1000..9999)}.txt"

# Guardar el hash en el archivo
File.open(nombre_archivo, 'w') do |archivo|
  archivo.puts contacto.to_json
end

puts "Información de contacto guardada en: #{nombre_archivo}"