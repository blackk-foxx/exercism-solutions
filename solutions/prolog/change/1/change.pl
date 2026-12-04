:- use_module(library(clpfd)).

fewest_coins(Coins, Target, Change) :-
    once((
        change_length(Coins, Target, Length),
        change_domain(Coins, Length, Change),
        chain(Change, #=<),
        sum(Change, #=, Target),
        labeling([min(Length)], Change)
    )).

change_length(Coins, Target, Length) :-
    min_list(Coins, SmallestCoin),
    0 #=< Length, Length #=< Target // SmallestCoin,
    indomain(Length).

change_domain(Coins, Length, Change) :-
    list_domain_disjunction(Coins, Domain),
    length(Change, Length),
    Change ins Domain.

list_domain_disjunction([I | Is], Disjunction) :-
    foldl(disjunction, Is, I, Disjunction).

disjunction(A, B, C) :- C = \/(B, A).
