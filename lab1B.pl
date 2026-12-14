%male facts
male(robert).
male(john).
male(david).
male(peter).
male(charlie).
male(bob).
male(edward).

%female facts
female(linda).
female(mary).
female(helen).
female(susan).
female(alice).
female(diana).

% parents fact
% parent(parent,child)
%
% robert and linda's children
parent(robert,john).
parent(robert,david).
parent(robert,peter).
parent(linda,john).
parent(linda,david).
parent(linda,peter).

%john and mary's children
parent(john,alice).
parent(john,bob).
parent(mary,alice).
parent(mary,bob).

%david and helen's children
parent(david,diana).
parent(david,charlie).
parent(helen,diana).
parent(helen,charlie).

%peter and susan's child
parent(susan,edward).
parent(peter,edward).

%father
father(X,Y):-
    male(X),
    parent(X,Y).

%mother
mother(X,Y):-
    female(X),
    parent(X,Y).

%son
son(X,Y):-
    male(X),
    parent(Y,X).

%daughter
daughter(X,Y):-
    female(X),
    parent(Y,X).

%sibling
sibling(X,Y):-
    parent(P,X),
    parent(P,Y),
    X\=Y.

%brother
brother(X,Y):-
    male(X),
    sibling(X,Y).

%sister
sister(X,Y):-
    female(X),
    sibling(X,Y).

%grandfather
grandfather(X,Y):-
    male(X),
    parent(X,Z),
    parent(Z,Y).

%grandmother
grandmother(X,Y):-
    female(X),
    parent(X,Z),
    parent(Z,Y).

%uncle
uncle(X,Y):-
    male(X),
    sibling(X,Z),
    parent(Z,Y).

%aunt
aunt(X,Y):-
    female(X),
    sibling(X,Z),
    parent(Z,Y).

%cousin
cousin(X,Y):-
    parent(P1,X),
    parent(P2,Y),
    sibling(P1,P2),
    X\=Y.

%nephew
nephew(X,Y):-
    male(X),
    sibling(Y,Z),
    parent(Z,X).

%niece
niece(X,Y):-
    female(X),
    sibling(Y,Z),
    parent(Z,X).


%marriage facts
married(robert,linda).
married(john,mary).
married(david,helen).
married(peter,susan).

%husband
husband(X,Y):-
    male(X),
    married(X,Y).

%wife
wife(X,Y):-
    female(X),
    married(Y,X).


