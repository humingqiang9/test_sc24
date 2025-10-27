-- Функция для объединения двух списков
concatenateLists :: [a] -> [a] -> [a]
concatenateLists list1 list2 = list1 ++ list2

-- Альтернативная реализация с помощью рекурсии
mergeListsRecursive :: [a] -> [a] -> [a]
mergeListsRecursive [] ys = ys
mergeListsRecursive (x:xs) ys = x : mergeListsRecursive xs ys

-- Примеры использования:
-- concatenateLists [1, 2, 3] [4, 5, 6] вернет [1, 2, 3, 4, 5, 6]
-- concatenateLists "Hello, " "World!" вернет "Hello, World!"