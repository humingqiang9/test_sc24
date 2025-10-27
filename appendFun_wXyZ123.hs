-- Функция для объединения двух списков
appendFun :: [a] -> [a] -> [a]
appendFun xs [] = xs
appendFun [] ys = ys
appendFun (x:xs) ys = x : appendFun xs ys

-- Функция для объединения нескольких списков
concatenateMultiple :: [[a]] -> [a]
concatenateMultiple [] = []
concatenateMultiple (x:xs) = appendFun x (concatenateMultiple xs)

-- Примеры использования:
-- appendFun [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- concatenateMultiple [[1, 2], [3, 4], [5, 6]] результат: [1, 2, 3, 4, 5, 6]