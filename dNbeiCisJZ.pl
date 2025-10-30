% База фактов о семье
parent(tom, bob).
parent(pam, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Определение детей
child(X, Y) :- parent(Y, X).

% Определение бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Определение братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Определение братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Определение сестер
sister(X, Y) :- sibling(X, Y), female(X).

% Пол
male(tom).
male(bob).
male(jim).
female(pam).
female(liz).
female(ann).
female(pat).