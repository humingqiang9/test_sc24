% Prolog predicate to check if a number is even
is_even(Number) :-
    Number mod 2 =:= 0.

% Alternative implementation with explicit check for integer
is_even_safe(Number) :-
    integer(Number),
    Number mod 2 =:= 0.