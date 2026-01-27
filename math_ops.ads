package Math_Operations is

   -- Функция сложения двух чисел
   function Add (A, B : Float) return Float;

   -- Функция вычитания двух чисел
   function Subtract (A, B : Float) return Float;

   -- Функция умножения двух чисел
   function Multiply (A, B : Float) return Float;

   -- Функция деления двух чисел
   function Divide (A, B : Float) return Float;

   -- Функция возведения в степень
   function Power (Base, Exponent : Float) return Float;

   -- Функция вычисления квадратного корня
   function Square_Root (X : Float) return Float;

   -- Функция вычисления факториала
   function Factorial (N : Natural) return Integer;

end Math_Operations;