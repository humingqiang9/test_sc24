package body Math_Pkg_tnvmsixpza is

   -- Function to add two numbers
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   -- Function to calculate power
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Exp    : Integer := Integer(Exponent);
   begin
      if Exponent = Float(Exp) then
         if Exp >= 0 then
            for I in 1..Exp loop
               Result := Result * Base;
            end loop;
         elsif Exp < 0 then
            Result := 1.0 / Power(Base, Float(-Exp));
         end if;
      else
         -- For non-integer exponents, we use the basic implementation
         -- A more complete implementation would use logarithms
         raise Program_Error with "Non-integer exponents not fully implemented";
      end if;
      return Result;
   end Power;
   
   -- Function to calculate square root using Newton's method
   function Sqrt(Value : Float) return Float is
      X      : Float := Value;
      Tolerance : constant Float := 0.0001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            if abs(X - Value/X) < Tolerance then
               exit;
            end if;
            X := (X + Value/X) / 2.0;
         end loop;
      end if;
      return X;
   end Sqrt;
   
   -- Function to get absolute value
   function Abs_Val(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Abs_Val;

end Math_Pkg_tnvmsixpza;