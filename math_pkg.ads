-- Ada package for mathematical operations
package Math_Pkg is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer;

   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;

   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;

   -- Function to divide two integers (returns integer division)
   function Divide(A, B : Integer) return Integer;

   -- Function to calculate power (A raised to the power of B)
   function Power(A, B : Integer) return Integer;

   -- Function to calculate factorial of a number
   function Factorial(N : Integer) return Integer;

   -- Function to calculate greatest common divisor
   function GCD(A, B : Integer) return Integer;

   -- Function to calculate absolute value
   function Abs_Value(A : Integer) return Integer;

end Math_Pkg;