-- Функция для объединения двух списков
joinTwoLists :: [a] -> [a] -> [a]
joinTwoLists xs ys = 
  case xs of
    [] -> ys
    (x:xs') -> x : joinTwoLists xs' ys

-- Альтернативная реализация через scanl
scanConcat :: [a] -> [a] -> [a]
scanConcat xs ys = 
  let result = scanl (flip (:)) [] (reverse ys ++ reverse xs)
  in if null result then [] else last result

-- Примеры использования:
-- joinTwoLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- joinTwoLists "Hello" "World" результат: "HelloWorld"