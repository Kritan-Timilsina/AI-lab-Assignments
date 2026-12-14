%Represent a graph by a set of edges between two nodes and use function to trace the routing path.

edge(a,1).
edge(a,3).
edge(1,2).
edge(1,4).
edge(3,4).
edge(2,5).
edge(4,5).

path(X,Y) :-
    edge(X,Y).

path(X,Y) :-
    edge(X,Z),
    path(Z,Y).
