
type(intT).
type(boolT).

hastype(_, NUM, intT) :- integer(NUM).
hastype(_, EQ, boolT) :- EQ = true; EQ = false.
hastype(G, Y, T) :- member((Y, T), G).
hastype(G, x, T) :- member((x, T), G).
hastype(G, EQ1 + EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, EQ1 - EQ2, intT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 + EQ2, intT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 /\ EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, EQ1 * EQ2, intT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 / EQ2, intT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 * EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, EQ1 \/ EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, \+E, boolT) :- hastype(G, E, boolT).
hastype(G, EQ1 =:= EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, EQ1 < EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 > EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 >= EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 =\= EQ2, boolT) :- hastype(G, EQ1, boolT), hastype(G, EQ2, boolT).
hastype(G, EQ1 =:= EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 =< EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).
hastype(G, EQ1 =\= EQ2, boolT) :- hastype(G, EQ1, intT), hastype(G, EQ2, intT).


