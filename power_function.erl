-module(power_function).
-export([power/2]).

% Función recursiva para calcular la potencia de un número
% power(Base, Exponent)
power(_, 0) -> 1;  % Cualquier número elevado a 0 es 1
power(Base, 1) -> Base;  % Cualquier número elevado a 1 es él mismo
power(Base, Exponent) when Exponent > 1 ->
    Base * power(Base, Exponent - 1);  % Caso recursivo para exponentes positivos
power(Base, Exponent) when Exponent < 0 ->
    1 / power(Base, -Exponent).  % Caso para exponentes negativos