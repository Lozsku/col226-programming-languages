#Part A
mem(X,[]) :- fail.
mem(X,[X|_]) :- !.
mem(X,[_|R]) :- mem(X,R). 

reflexive_transitive(E,R,S):-reflexive(E,R,S);transitive(E,R,S).
reflexive((X,X),R,S):-mem(X,S),!.
reflexive((X,Y),R,S):-mem((X,Y),R),!.

transitive((X,Y),R,S):-mem((X,Y),R),!.
transitive((X,Z),R,S):-mem((X,Y), R),transitive((Y,Z), R,S).


reflexive_symmetric_transitive(E,R,S):-reflexive(E,R,S);transitive(E,R,S);symmetric(E,R,S).
symmetric((X,Y),R,S):-mem((X,Y),R),!.
symmetric((X,Y),R,S):-mem((Y,X),R),!.




subset([],L) :- !.
subset([X|R],L) :- mem(X,L), subset(R,L). 

eqset(L1, L2) :- subset(L1,L2), subset(L2,L1). 

del(X, [ ] , [ ]) :- !.
del(X, [X|R], Z) :- del(X, R, Z), !.
del(X, [Y|R], [Y|Z]) :- del(X, R, Z), !.

remdups([ ], [ ]) :- !.
remdups([X|R], [X|Z]) :- del(X, R, L), remdups(L, Z).

unionI([ ], S2, S2) :- !.
unionI(S1, [ ], S1) :- !.
unionI([X|R], S2, [X|Z]) :- del(X, S2, S3),  unionI(R, S3, Z).

append( [ ], L, L).
append( [X|R], L, [X|Z]) :- append(R, L, Z).

mapcons(X, [ ], [ ]) :- !.
mapcons(X, [Y|R], [ [X|Y] | Z ]) :- mapcons(X, R, Z).

powerI([ ], [ [ ] ]) :- !.
powerI([X|R], P) :- powerI(R, P1),  mapcons(X, P1, P2), append(P2, P1, P).


interI([], S2, []).
interI(S1, [], []).
interI([X],[X|S],[X]).
interI([X],[Y|S],P):-interI([X],S,P).
interI([X|S1],S2,S3):-interI([X],S2,SI),interI(S1,S2,SP),unionI(SI,SP,S3).




diffI([], S2, []).
diffI(S1, [], S1).
diffI(S1, [X|S2], A):-del(X,S1,K),diffI(K,S2,A).


cartesianI(S1,[],[]).
cartesianI(S1,[X|S2],E):- cartesianH(S1,X,E1),cartesianI(S1,S2,S3),unionI(E1,S3,E).


cartesianH([],X,[]).
cartesianH([Y|S1],X,[(Y,X)|E]):- cartesianH(S1,X,E).



dup([]):- fail.
dup([X|S]) :- mem(X,S), !.
dup([_|S]) :-dup(S).



