# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  var
    maxVal = size * size
    width = len($maxVal) + 1  # Ширина для форматирования
  
  # Вывод заголовка таблицы
  stdout.write(" " * (width + 2) * 2)
  for i in 1..size:
    stdout.write align($i, width)
  echo ""
  
  # Вывод разделительной линии
  stdout.write(" " * (width + 2) * 2)
  for i in 1..size:
    stdout.write("-" * width)
  echo ""
  
  # Вывод строк таблицы умножения
  for i in 1..size:
    stdout.write align($i, width)
    stdout.write(" | ")
    for j in 1..size:
      let result = i * j
      stdout.write align($result, width)
    echo ""

# Вызов процедуры для демонстрации
printMultiplicationTable(10)