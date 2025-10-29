% 定义父子/父女关系的基本事实
parent(john, mary).
parent(john, mike).
parent(mary, lisa).
parent(mary, tom).
parent(mike, ann).
parent(mike, bob).
parent(lisa, sam).
parent(tom, eve).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲且Y是Z的母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系（不区分性别）：X是Z的祖父母，如果X是Y的父母且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性基本事实
male(john).
male(mike).
male(tom).
male(bob).
male(sam).

% 定义女性基本事实
female(mary).
female(lisa).
female(ann).
female(eve).

% 祖孙关系（不区分性别）：X是Z的祖父母，如果X是Y的父母且Y是Z的父母
% 这与grandparent规则相同，但可以用于查询祖孙关系
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 特定的祖孙关系规则
grandchild(X, Z) :-
    grandparent(Z, X).

% 曾祖父母关系（如果需要更深层的关系）
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).