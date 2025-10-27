-- Функция для объединения двух списков
linkLists :: [a] -> [a] -> [a]
linkLists xs ys = 
  go xs
  where
    go [] = ys
    go (x:xs') = x : go xs'

-- Функция для объединения с подсчетом элементов
countConcat :: [a] -> [a] -> (Int, [a])
countConcat xs ys = (length result, result)
  where
    result = linkLists xs ys

-- Примеры использования:
-- linkLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- countConcat [1, 2, 3] [4, 5, 6] результат: (6, [1, 2, 3, 4, 5, 6])