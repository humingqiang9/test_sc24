-- Функция для объединения двух списков
mergeFun :: [a] -> [a] -> [a]
mergeFun xs ys = go xs ys
  where
    go [] ys' = ys'
    go (x:xs') ys' = x : go xs' ys'

-- Функция для объединения с фильтрацией (только уникальные элементы)
mergeUnique :: Eq a => [a] -> [a] -> [a]
mergeUnique xs ys = foldl addIfNotPresent xs ys
  where
    addIfNotPresent acc y
      | y `elem` acc = acc
      | otherwise = acc ++ [y]

-- Примеры использования:
-- mergeFun [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- mergeUnique [1, 2, 3] [3, 4, 5] результат: [1, 2, 3, 4, 5]