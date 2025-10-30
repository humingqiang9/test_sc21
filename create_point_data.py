import struct
import random
import os

# Определяем структуру точки (x: f32, y: f32)
point_data = struct.pack('ff', 3.5, 7.2)  # f32 x, f32 y

# Генерируем случайное имя файла
random_filename = f"point_data_{random.randint(0, 2**32-1)}.bin"

# Сохраняем данные в файл
with open(random_filename, 'wb') as f:
    f.write(point_data)

print(f"Point data (x: 3.5, y: 7.2) saved to file: {random_filename}")
print(f"File size: {os.path.getsize(random_filename)} bytes")