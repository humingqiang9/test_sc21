% База фактов Prolog о семье
% Родственные отношения

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).
male(алексей).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(наташа).
female(дарья).

% Родители и дети
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).

% Иван и Мария - родители Ольги
parent(иван, ольга).
parent(мария, ольга).

% Пётр и Анна - родители Андрея
parent(пётр, андрей).
parent(анна, андрей).

% Пётр и Анна - родители Екатерины
parent(пётр, екатерина).
parent(анна, екатерина).

% Сергей и Наташа - родители Дмитрия
parent(сергей, дмитрий).
parent(наташа, дмитрий).

% Андрей и Дарья - родители Алексея
parent(андрей, алексей).
parent(дарья, алексей).

% Браки
married(иван, мария).
married(пётр, анна).
married(сергей, наташа).
married(андрей, дарья).

% Правила для определения отношений
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, Parent), parent(Parent, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, Parent), parent(Parent, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.
brother(Brother, Sibling) :- sibling(Brother, Sibling), male(Brother).
sister(Sister, Sibling) :- sibling(Sister, Sibling), female(Sister).