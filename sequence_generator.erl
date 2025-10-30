-module(sequence_generator).
-export([generate_and_save/0]).

generate_and_save() ->
    % Using list comprehension to generate a sequence (squares of numbers 1 to 10)
    Sequence = [X*X || X <- lists:seq(1, 10)],
    
    % Generate a random filename
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    Filename = "sequence_output_" ++ RandomSuffix ++ ".txt",
    
    % Convert the sequence to a string for writing to file
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Write the sequence to the file
    case file:write_file(Filename, Content) of
        ok ->
            io:format("Sequence ~p saved to file: ~s~n", [Sequence, Filename]);
        {error, Reason} ->
            io:format("Error writing file ~s: ~p~n", [Filename, Reason])
    end.