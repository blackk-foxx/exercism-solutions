:- use_module(library(clpfd)).

maximum_value([], _, 0) :- !.
maximum_value(Items, Capacity, TotalValue) :-
    once((
        same_length(Items, Bs),
        Bs ins 0..1,
        maplist(get_weight, Items, Weights),
        maplist(get_value, Items, Values),
        scalar_product(Weights, Bs, #=<, Capacity),
        scalar_product(Values, Bs, #=, TotalValue),
        TotalValue #> 0,
        labeling([max(TotalValue)], Bs)
    )).

get_weight(item(Weight, _), Weight).

get_value(item(_, Value), Value).
