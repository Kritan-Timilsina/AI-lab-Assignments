%Implementation of for loop in prolog and using that print multiplication table of n and explain
% Multiplication table using recursion

table(N) :-
    print_table(N, 1).

print_table(N, I) :-
    I =< 10,
    Result is N * I,
    write(N), write(' x '),
    write(I), write(' = '),
    write(Result), nl,
    Next is I + 1,
    print_table(N, Next).

print_table(_, I) :-
    I > 10.
