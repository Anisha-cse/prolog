%knowledge base 1
woman(ria).
woman(jo).
woman(yogita).
playsAirGuitar(jo).
party.


%knowledge base 2
happy(yogita).
listens2Music(ria).
listens2Music(yogita):-
    happy(yogita).
playsAirGuitar(ria):-
    listens2Music(ria).
playsAirGuitar(yogita):-
    listens2Music(yogita).

%knowledgw base 3
happy(vanu).
listens2Music(bhoj).
playsAirGuitar(vanu):-
    listens2Music(vanu),
    happy(vanu).
playsAirGuitar(bhoj):-
    happy(bhoj).
playsAirGuitar(bhoj):-
    listens2Music(bhoj).

%knowledge base 4
woman(ria).
woman(jo).
woman(yogita).

loves(vanu,ria).
loves(madan,ria).
loves(pumpkin,honey_bunny).
loves(honey_bunny,pumpkin).

%Kknowledge base 5
loves(vanu,ria).
loves(madan,ria).
loves(pumpkin,honey_bunny).
loves(honey_bunny,pumpkin).

jealous(X,Y):-
    loves(X,Z), loves(Y,Z).

