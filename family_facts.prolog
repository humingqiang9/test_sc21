% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители
parent(alex, bob).      % alex - родитель bob
parent(anna, bob).      % anna - родитель bob
parent(alex, clara).    % alex - родитель clara
parent(anna, clara).    % anna - родитель clara
parent(bob, david).     % bob - родитель david
parent(beth, david).    % beth - родитель david
parent(bob, elena).     % bob - родитель elena
parent(beth, elena).    % beth - родитель elena

% Браки
married(alex, anna).
married(bob, beth).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).