import 'dart:io';
import 'dart:math';

void main() async {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 9.5,
    'Historia': 8.0,
    'Ciencias': 9.0,
    'Literatura': 7.5,
    'Programación': 10.0,
  };

  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, nota) {
    print('$materia: $nota');
  });

  // Generar un nombre de archivo aleatorio
  Random random = Random();
  String nombreAleatorio = 'calificaciones_${random.nextInt(100000)}.txt';

  print('\nGuardando en archivo: $nombreAleatorio');

  // Convertir el Map a formato JSON para guardar
  String contenido = calificaciones.entries
      .map((e) => '${e.key}: ${e.value}')
      .join('\n');

  // Guardar en archivo
  try {
    File archivo = File(nombreAleatorio);
    await archivo.writeAsString(contenido);
    print('Archivo guardado exitosamente!');
    
    // Leer y mostrar el contenido del archivo para verificar
    String contenidoLeido = await archivo.readAsString();
    print('\nContenido del archivo:\n$contenidoLeido');
  } catch (e) {
    print('Error al guardar el archivo: $e');
  }
}
