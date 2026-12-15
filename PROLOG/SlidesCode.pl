likes(john, mary).
likes(mary, sue).
likes(mary, tom).

e.
f.
b.
c :- a, b.
a :- e, f.


% f(0) = 1; for positive X, f(X) = 5.
f(0, 1).
f(X, 5) :- X > 0.

% g(X,Y) holds when Y is 2*X.
g(X, Y) :- Y is 2 * X.


speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, Language),
    speaks(Person2, Language),
    Person1 \= Person2.


p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

parent(X, Y) :- p(X, Y).
g(X, Y) :- p(X, Z), p(Z, Y).
grandparent(X, Y) :- g(X, Y).


factorial(0, 1).
factorial(N, Result) :-
    N > 0,
    M is N - 1,
    factorial(M, SubResult),
    Result is N * SubResult.

%  convention: fib(0)=1 and fib(1)=1.
fib(0, 1).
fib(1, 1).
fib(N, Result) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, R1),
    fib(N2, R2),
    Result is R1 + R2.


member1(X, [X|_]).
member1(X, [_|Tail]) :-
    member1(X, Tail).

append1([], List, List).
append1([Head|Tail], List2, [Head|Rest]) :-
    append1(Tail, List2, Rest).

bsort(List, Sorted) :-
    append(Left, [A, B|Right], List),
    B < A,
    !,
    append(Left, [B, A|Right], Swapped),
    bsort(Swapped, Sorted).
bsort(List, List).
