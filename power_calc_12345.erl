-module(power_calc_12345).
-export([power/2]).

%% Recursive function to calculate base raised to the power of exponent
power(_, 0) ->
    1;
power(Base, Exp) when Exp > 0 ->
    Base * power(Base, Exp - 1);
power(Base, Exp) when Exp < 0 ->
    1 / power(Base, -Exp).