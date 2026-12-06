%male facts
male(robert).
male(john).
male(david).
male(peter).
male(bob).
male(charlie).
male(edward).

% female facts
female(linda).
female(marry).
female(helen).
female(susan).
female(alice).
female(diana).

% married facts
married(robert,linda).
married(john,marry).
married(david,helen).
married(peter,susan).

%parent fact
parent(robert,john).
parent(robert,david).
parent(robert,peter).
parent(linda,john).
parent(linda,david).
parent(linda,peter).
parent(john,alice).
parent(john,bob).
parent(david,charlie).
parent(david,diana).
parent(helen,charlie).
parent(helen,diana).
parent(peter,edward).
parent(susan,edward).

%father logic
father(X,Y):-
    male(X),
    parent(X,Y).

%mother logic
mother(X,Y):-
    female(X),
    parent(X,Y).

%grandparent logic
grandparent(X,Y):-
    parent(A,Y),
    parent(X,A).

grandfather(X,Y):-
    male(X),
    grandparent(X,Y).

grandmother(X,Y):-
    female(X),
    grandparent(X,Y).

%grandchild logic
grandchild(X,Y):-
    grandparent(Y,X).

grandson(X,Y):-
    male(X),
    grandchild(X,Y).

granddaughter(X,Y):-
    female(X),
    grandchild(X,Y).

% uncle logic
uncle(X,Y):-
    brother(X,A),
    parent(A,Y).

% aunt logic
aunt(X,Y):-
    sister(X,A),
    parent(A,Y).





