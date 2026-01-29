% Predicate to check if a number is even
% Usage: even(Number) - succeeds if Number is even, fails if odd

even(Number) :-
    0 is Number mod 2.
