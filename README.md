# Ejemplo de Vector en Rust

Este proyecto contiene un ejemplo de cómo crear un vector en Rust, añadir elementos, mostrarlos y guardarlos en un archivo con nombre aleatorio.

## Código Rust

El archivo `vector_example.rs` contiene:

```rust
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push("Elemento 1");
    vector.push("Elemento 2");
    vector.push("Elemento 3");
    vector.push("Elemento 4");
    vector.push("Elemento 5");

    // Mostrar los elementos del vector
    println!("Elementos en el vector:");
    for (index, element) in vector.iter().enumerate() {
        println!("{}: {}", index, element);
    }

    // Generar un nombre de archivo aleatorio basado en la marca de tiempo
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_secs();
    let filename = format!("vector_output_{}.txt", now);

    // Guardar los elementos del vector en el archivo
    let mut file = File::create(&filename)
        .expect("No se pudo crear el archivo");

    writeln!(file, "Elementos en el vector:").expect("No se pudo escribir en el archivo");
    for (index, element) in vector.iter().enumerate() {
        writeln!(file, "{}: {}", index, element).expect("No se pudo escribir en el archivo");
    }

    println!("Los elementos del vector han sido guardados en el archivo: {}", filename);
}
```

## Funcionalidad

1. Se crea un vector vacío
2. Se añaden 5 elementos al vector
3. Se muestran los elementos en la consola
4. Se genera un nombre de archivo único basado en la marca de tiempo
5. Se guarda el contenido del vector en un archivo de texto

## Compilación y ejecución

Para compilar y ejecutar este código, necesitas tener Rust instalado:

```bash
rustc vector_example.rs
./vector_example
```

El programa generará un archivo con un nombre como `vector_output_1234567890.txt` que contendrá los elementos del vector.