package body Math_Operations is
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      Temp_Exponent : Integer := Integer(Exponent);
   begin
      -- Simple implementation for integer exponents
      if Exponent = Float(Temp_Exponent) and then Temp_Exponent >= 0 then
         for I in 1 .. Temp_Exponent loop
            Result := Result * Base;
         end loop;
      else
         -- For non-integer exponents, we would need more complex implementation
         -- This is a simplified version
         Result := Base ** Exponent;  -- Ada's built-in exponentiation
      end if;
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      return Value ** 0.5;  -- Ada's built-in exponentiation
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
   
   function Maximum(A, B : in Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Maximum;
   
   function Minimum(A, B : in Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Minimum;

end Math_Operations;