-module(list_comp).
-export([generate_and_save/0]).

generate_and_save() ->
    % Generate a sequence using list comprehension (list comprehension in Erlang is done with LC syntax)
    Sequence = [X * 2 || X <- lists:seq(1, 10)], % Example: doubles of numbers 1-10
    
    % Generate a random filename
    RandomName = generate_random_filename(),
    
    % Convert the sequence to a string for writing to file
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Write to the file
    ok = file:write_file(RandomName, Content),
    
    io:format("Generated sequence ~p and saved to ~s~n", [Sequence, RandomName]).

% Function to generate a random filename
generate_random_filename() ->
    % Get current timestamp for uniqueness
    {MegaSecs, Secs, MicroSecs} = os:timestamp(),
    RandomPart = integer_to_list(MegaSecs) ++ integer_to_list(Secs) ++ integer_to_list(MicroSecs),
    "sequence_" ++ RandomPart ++ ".txt".