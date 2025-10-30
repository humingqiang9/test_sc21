import std/[strutils, random, times]

# Inicializar generador de números aleatorios
randomize()

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Dividir los nombres en palabras y formatear cada una
  let firstNameParts = firstName.split(' ')
  let lastNameParts = lastName.split(' ')
  
  var formattedFirstName = ""
  var formattedLastName = ""
  
  for part in firstNameParts:
    if formattedFirstName.len > 0:
      formattedFirstName.add(" ")
    formattedFirstName.add(capitalizeAscii(part.toLowerAscii()))
  
  for part in lastNameParts:
    if formattedLastName.len > 0:
      formattedLastName.add(" ")
    formattedLastName.add(capitalizeAscii(part.toLowerAscii()))
  
  result = formattedFirstName & " " & formattedLastName

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(extension: string = ".txt"): string =
  let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var fileName = ""
  
  # Generar un nombre aleatorio de 10 caracteres
  for i in 0..9:
    fileName.add(chars[rand(chars.high)])
  
  result = fileName & extension

# Ejemplo de uso con nombres compuestos
let firstName = "maría del carmen"
let lastName = "garcía lópez"
let fullName = formatFullName(firstName, lastName)
echo "Nombre formateado: ", fullName

# Generar nombre de archivo aleatorio
let randomFileName = generateRandomFileName()
echo "Nombre del archivo: ", randomFileName

# Guardar el nombre formateado en el archivo
writeFile(randomFileName, fullName)
echo "Nombre guardado en el archivo: ", randomFileName