:- use_module(library(plunit)).
:- consult('SlidesCode.pl').

:- begin_tests(test cases).


% likes, facts and rules
test(likes_john_mary) :-
    likes(john, mary).

test(likes_mary_pizza) :-
    likes(mary, pizza).

test(likes_john_pizza) :-
    likes(john, pizza).

test(likes_unknown_pair, [fail]) :-
    likes(john, unknown).

test(friend_alice_bob) :-
    friend(alice, bob).

test(friend_bob_alice) :-
    friend(bob, alice).

test(friend_non_mutual, [fail]) :-
    friend(john, mary).



% logic programming
test(human_socrates) :-
    human(socrates).

test(human_plato) :-
    human(plato).

test(mortal_socrates) :-
    mortal(socrates).

test(mortal_plato) :-
    mortal(plato).

test(nonhuman_not_mortal, [fail]) :-
    mortal(unknown).


% family 
test(parent_fact) :-
    parent(john, mary).

test(parent_another_fact) :-
    parent(john, david).

test(child_rule) :-
    child(mary, john).

test(grandparent_rule) :-
    grandparent(john, susan).

test(grandparent_another) :-
    grandparent(john, peter).

test(not_grandparent, [fail]) :-
    grandparent(mary, peter).

test(sibling_rule) :-
    sibling(mary, david).

test(not_sibling_same_person, [fail]) :-
    sibling(mary, mary).

test(ancestor_direct) :-
    ancestor(john, mary).

test(ancestor_indirect) :-
    ancestor(john, susan).

test(ancestor_deep) :-
    ancestor(alice, peter).


% factorial
test(factorial_zero, true(Result == 1)) :-
    factorial(0, Result).

test(factorial_one, true(Result == 1)) :-
    factorial(1, Result).

test(factorial_five, true(Result == 120)) :-
    factorial(5, Result).

test(factorial_ten, true(Result == 3628800)) :-
    factorial(10, Result).

test(factorial_negative, [fail]) :-
    factorial(-1, _).


% fibonacci
% convention: fib(0) = 1, fib(1) = 1
test(fib_zero, true(Result == 1)) :-
    fib(0, Result).

test(fib_one, true(Result == 1)) :-
    fib(1, Result).

test(fib_two, true(Result == 2)) :-
    fib(2, Result).

test(fib_three, true(Result == 3)) :-
    fib(3, Result).

test(fib_six, true(Result == 13)) :-
    fib(6, Result).

test(fib_negative, [fail]) :-
    fib(-1, _).


% conversational
test(greeting_hello) :-
    greeting(hello, hi).

test(greeting_hi) :-
    greeting(hi, hello).

test(greeting_goodbye) :-
    greeting(goodbye, farewell).

test(respond_hello, true(Output == hi)) :-
    respond(hello, Output).

test(respond_goodbye, true(Output == farewell)) :-
    respond(goodbye, Output).

test(unknown_greeting, [fail]) :-
    respond(unknown, _).


% recursion
test(sum_to_zero, true(Result == 0)) :-
    sum_to(0, Result).

test(sum_to_five, true(Result == 15)) :-
    sum_to(5, Result).

test(sum_to_ten, true(Result == 55)) :-
    sum_to(10, Result).

test(power_zero, true(Result == 1)) :-
    power(5, 0, Result).

test(power_positive, true(Result == 32)) :-
    power(2, 5, Result).

test(power_one, true(Result == 7)) :-
    power(7, 1, Result).

test(gcd_basic, true(Result == 6)) :-
    gcd(48, 18, Result).

test(gcd_same_number, true(Result == 12)) :-
    gcd(12, 12, Result).

test(gcd_zero_remainder, true(Result == 5)) :-
    gcd(5, 0, Result).


% list oprations
test(member_head) :-
    member_custom(a, [a, b, c]).

test(member_middle) :-
    member_custom(b, [a, b, c]).

test(member_tail) :-
    member_custom(c, [a, b, c]).

test(member_missing, [fail]) :-
    member_custom(z, [a, b, c]).

test(length_empty, true(Length == 0)) :-
    list_length([], Length).

test(length_singleton, true(Length == 1)) :-
    list_length([a], Length).

test(length_multiple, true(Length == 4)) :-
    list_length([a, b, c, d], Length).

test(list_sum_empty, true(Sum == 0)) :-
    list_sum([], Sum).

test(list_sum_positive, true(Sum == 10)) :-
    list_sum([1, 2, 3, 4], Sum).

test(append_empty_left, true(Result == [a, b])) :-
    append_custom([], [a, b], Result).

test(append_empty_right, true(Result == [a, b])) :-
    append_custom([a, b], [], Result).

test(append_two_lists, true(Result == [a, b, c])) :-
    append_custom([a, b], [c], Result).

test(reverse_empty, true(Result == [])) :-
    reverse_custom([], Result).

test(reverse_singleton, true(Result == [a])) :-
    reverse_custom([a], Result).

test(reverse_multiple, true(Result == [c, b, a])) :-
    reverse_custom([a, b, c], Result).


% bubble sort
test(bsort_empty, true(Result == [])) :-
    once(bubble_sort([], Result)).

test(bsort_singleton, true(Result == [9])) :-
    once(bubble_sort([9], Result)).

test(bsort_already_sorted, true(Result == [1, 2, 3])) :-
    once(bubble_sort([1, 2, 3], Result)).

test(bsort_reverse_order, true(Result == [1, 2, 3, 4])) :-
    once(bubble_sort([4, 3, 2, 1], Result)).

test(bsort_slide_example, true(Result == [1, 2, 3, 5])) :-
    once(bubble_sort([5, 2, 3, 1], Result)).

test(bsort_duplicates, true(Result == [1, 1, 2, 3])) :-
    once(bubble_sort([3, 1, 2, 1], Result)).

:- end_tests(test cases).
