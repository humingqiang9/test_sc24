% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).

% Браки
married(иван, мария).
married(пётр, ольга).

% Родительские отношения
parent(иван, анна).    % Иван - отец Анны
parent(мария, анна).   % Мария - мать Анны
parent(иван, сергей).  % Иван - отец Сергея
parent(мария, сергей). % Мария - мать Сергея
parent(пётр, андрей).  % Пётр - отец Андрея
parent(ольга, андрей). % Ольга - мать Андрея
parent(екатерина, ольга). % Екатерина - мать Ольги

% Правила для определения родственных связей
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
son(Child, Parent) :- parent(Parent, Child), male(Child).
daughter(Child, Parent) :- parent(Parent, Child), female(Child).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, Parent), parent(Parent, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, Parent), parent(Parent, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.
brother(Brother, Sibling) :- sibling(Brother, Sibling), male(Brother).
sister(Sister, Sibling) :- sibling(Sister, Sibling), female(Sister).