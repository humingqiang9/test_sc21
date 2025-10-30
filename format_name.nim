import std/strutils
import std/random
import std/os

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generar un nombre de archivo aleatorio
proc generateRandomFilename(extension: string = ".txt"): string =
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var filename = ""
  randomize()
  for i in 0..9:  # Generar 10 caracteres aleatorios
    filename.add(chars[rand(chars.high)])
  result = filename & extension

# Ejemplo de uso
let firstName = "juan"
let lastName = "perez"
let fullName = formatFullName(firstName, lastName)

let randomFilename = generateRandomFilename()
echo "Nombre completo formateado: ", fullName
echo "Nombre del archivo: ", randomFilename

# Guardar el nombre formateado en el archivo
writeFile(randomFilename, fullName)
echo "Nombre guardado en archivo: ", getCurrentDir() / randomFilename