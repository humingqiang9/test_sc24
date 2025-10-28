-- Ada package body for mathematical operations
package body Math_Pkg is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   -- Function to divide two integers (returns integer division)
   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   -- Function to calculate power (A raised to the power of B)
   function Power(A, B : Integer) return Integer is
      Result : Integer := 1;
      Abs_B  : Integer := B;
   begin
      if B < 0 then
         raise Constraint_Error with "Negative exponents not supported in integer power";
      end if;
      
      for I in 1 .. B loop
         Result := Result * A;
      end loop;
      
      return Result;
   end Power;

   -- Function to calculate factorial of a number
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial not defined for negative numbers";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;

   -- Function to calculate greatest common divisor
   function GCD(A, B : Integer) return Integer is
      Temp : Integer;
      X : Integer := A;
      Y : Integer := B;
   begin
      X := abs X;
      Y := abs Y;
      
      while Y /= 0 loop
         Temp := Y;
         Y := X mod Y;
         X := Temp;
      end loop;
      
      return X;
   end GCD;

   -- Function to calculate absolute value
   function Abs_Value(A : Integer) return Integer is
   begin
      return abs A;
   end Abs_Value;

end Math_Pkg;