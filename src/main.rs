use std::fs::File;
use std::io::Write;
use rand::Rng;
use serde::{Deserialize, Serialize};
use serde_json;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_number: u32 = rng.gen();
    let filename = format!("user_data_{}.json", random_number);

    // Сериализуем структуру в JSON и сохраняем в файл
    let user_json = serde_json::to_string(&user).expect("Serialization failed");
    let mut file = File::create(&filename).expect("File creation failed");
    file.write_all(user_json.as_bytes()).expect("Write failed");

    println!("User data saved to file: {}", filename);
}