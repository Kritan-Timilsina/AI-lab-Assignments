%Develop friendship Relationship in prolog using recursive function and experiment with different forms of queries and explain
friend(kritan,aarjan).
friend(aarjan,aaditya).
friend(aaditya,dipsan).
friend(dipsan,reeti).
friend(reeti,deeya).
friend(deeya,khushi).
friend(khushi,ganesh).
friend(ganesh,kritan).
friend(ram,shyam).

%mutual friendship
friendship(X,Y):-
    friend(X,Y).
friendship(X,Y):-
    friend(Y,X).


%mutual-friend
connected(X,Y):-
    friendship(X,Y).
connected(X,Y):-
    friendship(X,Z),
    connected(Z,Y).
