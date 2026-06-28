fun(A,B):-fun(A-1,B),fun(A,B-1).
fun(A,B):-!.
fun(X) :-red(X),car(X).
fun(X) :- blue(X), bike(X).
car("v").
car(ford_escort).
bike(harley_davidson).
red("v").
red(ford_escort).
blue(harley_davidson).

add(X,Y,Z):-Z=X+Y.
mul(X,Y,Z):-Z=X*Y.
append([], L, L).
append([X|S], Y, [X|Z]) :-append(S, Y, Z).

mul([],L,A):-A=L.
mul([X|S],Y,A):-mul(S,Y*X,A).

