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

% Родители (parent(родитель, ребенок))
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(beth, david).
parent(bob, elena).
parent(beth, elena).
parent(charlie, edward).
parent(diana, edward).

% Правила

% Ребенок
child(X, Y) :- parent(Y, X).

% Отец
father(X, Y) :- parent(X, Y), male(X).

% Мать
mother(X, Y) :- parent(X, Y), female(X).

% Брат
brother(X, Y) :- male(X), parent(Z, X), parent(Z, Y), X \= Y.

% Сестра
sister(X, Y) :- female(X), parent(Z, X), parent(Z, Y), X \= Y.

% Дедушка
grandfather(X, Z) :- parent(Y, Z), father(X, Y).

% Бабушка
grandmother(X, Z) :- parent(Y, Z), mother(X, Y).

% Сын
son(X, Y) :- child(X, Y), male(X).

% Дочь
daughter(X, Y) :- child(X, Y), female(X).