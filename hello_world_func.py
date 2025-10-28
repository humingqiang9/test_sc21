import uuid

def hello_world():
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = f'hello_world_{str(uuid.uuid4())[:8]}.py'

# Сохранение функции в файл со случайным именем
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write("def hello_world():\n    print('Привет, мир!')\n\nif __name__ == '__main__':\n    hello_world()\n")

print(f'Функция сохранена в файл: {random_filename}')