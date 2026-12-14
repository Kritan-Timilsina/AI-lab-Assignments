
fib(0, 0).
fib(1, 1).

% Recursive rule
fib(N, F) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, F1),
    fib(N2, F2),
    F is F1 + F2.

% Main predicate
fibonacci(N) :-
    print_fib(0, N).

% Print Fibonacci series
print_fib(I, N) :-
    I < N,
    fib(I, F),
    write(F),
    write(' '),
    I1 is I + 1,
    print_fib(I1, N).

% Stopping condition
print_fib(I, N) :-
    I >= N.
