-- Функция для объединения двух списков
combineTwoLists :: [a] -> [a] -> [a]
combineTwoLists xs ys = 
  let helper [] acc = reverse acc
      helper (x:xs) acc = helper xs (x:acc)
  
  in helper (reverse ys) (reverse xs)

-- Функция для объединения с реверсом результата
reverseConcat :: [a] -> [a] -> [a]
reverseConcat xs ys = reverse $ combineTwoLists xs ys

-- Примеры использования:
-- combineTwoLists [1, 2, 3] [4, 5, 6] результат: [1, 2, 3, 4, 5, 6]
-- reverseConcat [1, 2, 3] [4, 5, 6] результат: [6, 5, 4, 3, 2, 1]