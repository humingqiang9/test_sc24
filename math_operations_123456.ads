package Math_Operations is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
   -- Function to get absolute value
   function Absolute_Value(Value : in Float) return Float;
   
   -- Function to find maximum of two values
   function Maximum(A, B : in Float) return Float;
   
   -- Function to find minimum of two values
   function Minimum(A, B : in Float) return Float;

end Math_Operations;