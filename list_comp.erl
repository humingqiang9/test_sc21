-module(list_comp).
-export([generate_and_save/0, generate_sequence/0]).

% Generate a sequence using list comprehension
generate_sequence() ->
    [X * 2 || X <- lists:seq(1, 10)].

% Generate sequence and save to a file with random name
generate_and_save() ->
    Sequence = generate_sequence(),
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    FileName = "sequence_" ++ RandomSuffix ++ ".txt",
    ok = file:write_file(FileName, io_lib:format("~p~n", [Sequence])),
    io:format("Sequence ~p saved to file: ~s~n", [Sequence, FileName]),
    FileName.