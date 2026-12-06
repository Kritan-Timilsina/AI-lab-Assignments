male(kritan).
male(kunal).
male(krishna).
male(arjun).
male(bheem).
female(kriti).
female(kanta).
female(sita).

parent(krishna,kritan).
parent(krishna,kunal).
parent(kriti,kritan).
parent(kriti,kunal).

brother(kritan,kunal).
brother(arjun,krishna).
brother(bheem,krishna).


siblings(X,Y):-
    parent(P,X),parent(P,Y),
    X\=Y.


married(krishna,kriti).
married(bheem,kanta).
married(arjun,sita).

husband(X,Y):-
    married(X,Y).
wife(X,Y):-
    married(Y,X).

uncle(X,Y):-
    brother(X,A),
    parent(A,Y).

aunt(A,Y):-
    wife(A,X),
    uncle(X,Y).

sisterInLaw(A,X):-
    siblings(X,Y),
    wife(A,Y).
brotherInLaw(A,X):-
    siblings(X,Y),
    husband(A,Y).

nephew(A,X):-
    siblings(X,Y),
    parent(Y,A),
    male(A).
