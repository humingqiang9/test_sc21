import strutils, random, times, os

# Inicializar el generador de números aleatorios
randomize()

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let timestamp = $(getTime().toUnix)
  let randomNum = rand(100000..999999)
  return "nombre_formateado_" & timestamp & "_" & $randomNum & ".txt"

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Convertir la primera letra de cada nombre/apellido a mayúscula y el resto a minúscula
  let formattedFirstName = firstName.capitalizeAscii()
  let formattedLastName = lastName.capitalizeAscii()
  return formattedFirstName & " " & formattedLastName

# Ejemplo de uso
let nombre = "juan"
let apellido = "pÉrez"
let nombreFormateado = formatFullName(nombre, apellido)

# Generar un nombre de archivo aleatorio
let nombreArchivo = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(nombreArchivo, nombreFormateado)

echo "Nombre formateado: ", nombreFormateado
echo "Guardado en archivo: ", nombreArchivo