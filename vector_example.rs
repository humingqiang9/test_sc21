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