-- Функция для объединения двух списков
joinLists :: [a] -> [a] -> [a]
joinLists = (++)

-- Альтернативная реализация с сопоставлением с образцом
combineLists :: [a] -> [a] -> [a]
combineLists xs [] = xs
combineLists [] ys = ys
combineLists (x:xs) ys = x : combineLists xs ys

-- Примеры использования:
-- joinLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- joinLists "ABC" "DEF" результат: "ABCDEF"