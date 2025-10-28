import json
import random
import string

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра структуры пользователя
user = User("John Doe", 30)

# Генерируем случайное имя файла
random_filename = f"user_data_{''.join(random.choices(string.ascii_lowercase + string.digits, k=10))}.json"

# Сохраняем данные в файл
with open(random_filename, 'w') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"User data saved to file: {random_filename}")