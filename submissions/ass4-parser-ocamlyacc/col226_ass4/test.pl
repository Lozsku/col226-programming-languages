fun(A,B):-fun(A-1,B),fun(A,B-1).
fun(A,B):-!.
fun(X) :-red(X),car(X).
fun(X) :- blue(X), bike(X).
car("vw_beatle").
car(ford_escort).
bike(harley_davidson).
red("vw_beatle").
red(ford_escort).
blue(harley_davidson).
fun(X) :- red(X) ; car(X).
