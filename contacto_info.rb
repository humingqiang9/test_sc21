require 'securerandom'
require 'json'

# Hash con información de contacto
contacto = {
  nombre: "Juan Pérez",
  email: "juan.perez@email.com",
  telefono: "+34 612 345 678",
  direccion: "Calle Mayor 123, Madrid",
  empresa: "Tech Solutions S.L."
}

# Generar nombre de archivo aleatorio
nombre_aleatorio = "contacto_#{SecureRandom.hex(8)}.json"

# Guardar el hash en un archivo JSON
File.open(nombre_aleatorio, 'w') do |archivo|
  archivo.write(contacto.to_json)
end

puts "Información de contacto guardada en: #{nombre_aleatorio}"
puts "Contenido:"
puts contacto.to_json
