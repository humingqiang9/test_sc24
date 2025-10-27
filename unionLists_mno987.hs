-- Функция для объединения двух списков
unionLists :: [a] -> [a] -> [a]
unionLists xs ys = foldr (:) ys xs

-- Альтернативная реализация с использованием foldl
appendLists :: [a] -> [a] -> [a]
appendLists xs ys = foldl (flip (:)) (reverse ys) (reverse xs)

-- Примеры использования:
-- unionLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- unionLists ['a', 'b'] ['c', 'd'] результат: "abcd"