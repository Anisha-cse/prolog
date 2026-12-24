%knowledge base 1
player(arjun).
player(bikash).
player(suman).

playsFootball(bikash).
sportsDay.

%knowledge base 2( rukes with dependencies)
fit(suman).
likesSports(arjun).
likesSports(suman):-
    fit(suman).
playsFootball(arjun):-
    likesSports(arjun).
playsFootball(suman):-
    likesSports(suman).

%knowledge base 3( rules with multiple conditions)
fit(rohan).
likesSports(nischal).
playsFootball(rohan):-
    likesSports(rohan),
    fit(rohan).
playsFootball(nischal):-
    fit(nischal).
playsFootball(nischal):-
    likesSports(nischal).

%knowledge base 4( relationshipl bewteeen playes and coaches)
player(arjun).
player(bikash).
player(suman).

supports(rohan,arjun).
supports(nischal,arjun).

supports(karan,dipesh).
supports(dipesh,karan).

%knowledge base 5(rivalry between player)
supports(rohan,arjun).
supports(nischal,arjun).

supports(karan,dipesh).
supports(dipesh,karan).
rival(X,Y):-
    supports(X,Z),
    supports(Y,Z).

