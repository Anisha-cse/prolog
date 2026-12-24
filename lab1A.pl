% Knowledge Base 1(simple facts)

player(arjun).
player(bikash).
player(suman).
playsFootball(bikash).
sportsDay.


% Knowledge Base 2(rules with dependencies)

fit(suman).
likesSports(arjun).
likesSports(suman) :-
    fit(suman).
playsFootball(arjun) :-
    likesSports(arjun).
playsFootball(suman) :-
    likesSports(suman).


% Knowledge Base 3(rules with multiple conditions)

fit(rohan).
likesSports(nischal).
playsFootball(rohan) :-
    likesSports(rohan),
    fit(rohan).
playsFootball(nischal) :-
    fit(nischal).
playsFootball(nischal) :-
    likesSports(nischal).

% Knowledge Base 4(relationships between players and coaches)

player(arjun).
player(bikash).
player(suman).

supports(rohan, arjun).
supports(nischal, arjun).

supports(karan, dipesh).
supports(dipesh, karan).


% Knowledge Base 5(rivalry between players)

supports(rohan, arjun).
supports(nischal, arjun).

supports(karan, dipesh).
supports(dipesh, karan).

rival(X, Y) :-
    supports(X, Z),
    supports(Y, Z).
