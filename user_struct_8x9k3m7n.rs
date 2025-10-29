// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Выводим информацию о пользователе
    println!("Пользователь: {}, возраст: {}", user.name, user.age);

    // Сохраняем данные в файл
    use std::fs::File;
    use std::io::Write;

    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл user_data.txt");
}