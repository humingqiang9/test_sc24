-- Функция для объединения двух списков
concatLists :: [a] -> [a] -> [a]
concatLists [] ys = ys
concatLists (x:xs) ys = x : concatLists xs (ys)

-- Вспомогательная функция для проверки длины результата
resultLength :: [a] -> [a] -> Int
resultLength xs ys = length xs + length ys

-- Примеры использования:
-- concatLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- concatLists "Hello" "World" результат: "HelloWorld"