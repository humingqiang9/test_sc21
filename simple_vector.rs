use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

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
    
    // Create a random filename using current time
    let start = SystemTime::now();
    let random_filename = format!("vector_data_{}.txt", start.duration_since(UNIX_EPOCH).unwrap().as_secs());
    
    // Write vector elements to file
    let mut file = File::create(&random_filename).unwrap();
    for element in &my_vector {
        writeln!(file, "{}", element).unwrap();
    }
    
    println!("\nVector saved to file: {}", random_filename);
}