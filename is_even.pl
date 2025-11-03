% Prolog predicate to check if a number is even
% Usage: is_even(Number)
is_even(X) :-
    integer(X),           % Ensure X is an integer
    X mod 2 =:= 0.        % Check if the remainder when divided by 2 is 0

% Alternative implementation using recursion (for educational purposes)
% is_even(0).
% is_even(X) :-
%     X > 0,
%     X1 is X - 2,
%     is_even(X1).
% is_even(X) :-
%     X < 0,
%     X1 is X + 2,
%     is_even(X1).