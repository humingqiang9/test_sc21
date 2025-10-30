% Define parent-child relationships
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent relationship
% A person X is a grandparent of person Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandchild relationship (inverse of grandparent)
grandchild(Z, X) :- grandparent(X, Z).