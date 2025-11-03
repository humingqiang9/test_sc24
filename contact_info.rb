#!/usr/bin/env ruby

# Información de contacto almacenada en un hash
contact_info = {
  nombre: "Juan Pérez",
  correo: "juan.perez@example.com",
  telefono: "+1234567890",
  direccion: "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
random_filename = "contact_#{rand(1000000)}.txt"

# Guardar el hash en el archivo
File.open(random_filename, 'w') do |file|
  file.write(contact_info.to_s)
end

puts "Información de contacto guardada en: #{random_filename}"