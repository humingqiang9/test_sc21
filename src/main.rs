use rand::Rng;
use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;

#[derive(Serialize, Deserialize, Debug)]
struct VectorData {
    elements: Vec<String>,
}

fn main() {
    // Create a vector
    let mut my_vector: Vec<String> = Vec::new();
    
    // Add elements to the vector
    my_vector.push("Element 1".to_string());
    my_vector.push("Element 2".to_string());
    my_vector.push("Element 3".to_string());
    my_vector.push("Rust".to_string());
    my_vector.push("Vector".to_string());
    my_vector.push("Demo".to_string());
    
    // Display the elements
    println!("Vector elements:");
    for (index, element) in my_vector.iter().enumerate() {
        println!("  {}: {}", index, element);
    }
    
    // Create a random filename
    let mut rng = rand::thread_rng();
    let random_filename = format!("vector_data_{}.json", rng.gen::<u32>());
    
    // Create VectorData struct to serialize
    let vector_data = VectorData {
        elements: my_vector,
    };
    
    // Serialize and save to file
    let json_data = serde_json::to_string_pretty(&vector_data).unwrap();
    let mut file = File::create(&random_filename).unwrap();
    file.write_all(json_data.as_bytes()).unwrap();
    
    println!("\nVector saved to file: {}", random_filename);
}