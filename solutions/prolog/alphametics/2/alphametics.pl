:- use_module(library(clpfd)).

solve(Equation, Solution) :-
    once((
        equation_addends_sum(Equation, Addends, Sum),
        terms_pairs_values([Sum | Addends], Solution, Values),
        no_leading_zeros(Solution, [Sum | Addends]),
        check_arithmetic(Solution, Addends, Sum),
        label(Values)
    )).

equation_addends_sum(Equation, Addends, Sum) :-
    split_string(Equation, "==", " ", [Lhs, _, Rhs]), 
    split_string(Lhs, "+", " ", AddendStrings),
    maplist(string_chars, AddendStrings, Addends),
    string_chars(Rhs, Sum).

terms_pairs_values(Terms, Pairs, Values) :-
    flatten(Terms, UnsortedKeys),
    sort(UnsortedKeys, Keys),
    pairs_keys_values(Pairs, Keys, Values),
    Values ins 0..9,
    all_distinct(Values).

no_leading_zeros(Pairs, Terms) :-
    include(is_multidigit, Terms, MultidigitTerms),
    maplist(first_digit_nonzero(Pairs), MultidigitTerms).
    
is_multidigit(Term) :- length(Term, Length), Length #> 1.

first_digit_nonzero(Pairs, [FirstDigit | _]) :- 
    memberchk(FirstDigit-Value, Pairs),
    Value #> 0.

check_arithmetic(Pairs, Addends, Sum) :-
    max_length([Sum | Addends], ColumnCount),
    LastColumn is ColumnCount - 1,
    numlist(0, LastColumn, Columns),
    foldl(check_arithmetic_for_column(Pairs, Addends, Sum), Columns, 0, _).

max_length(Lists, MaxLength) :-
    maplist(length, Lists, Lengths),
    max_list(Lengths, MaxLength).

check_arithmetic_for_column(Pairs, Addends, Sum, Column, CarryIn, CarryOut) :-
    include(can_index(Column), Addends, SufficientAddends),
    maplist(nth0_rev(Column), SufficientAddends, AddendsDigits),
    nth0_rev(Column, Sum, SumDigit),
    check_column_arithmetic(Pairs, AddendsDigits, SumDigit, CarryIn, CarryOut).

can_index(Index, List) :- length(List, Length), Length #> Index.

nth0_rev(IndexFromEnd, List, Element) :-
    length(List, Length), 
    RevIndex is Length - IndexFromEnd, 
    nth1(RevIndex, List, Element).

check_column_arithmetic(Pairs, AddendColumn, SumColumn, CarryIn, CarryOut) :-
    maplist(letter_value(Pairs), AddendColumn, AddendValues),
    letter_value(Pairs, SumColumn, SumValue),
    sum(AddendValues, #=, BasicSum),
    SumValue #= (BasicSum + CarryIn) mod 10,
    CarryOut #= (BasicSum + CarryIn) // 10.

letter_value(ValueForLetter, Letter, Value) :-
    memberchk(Letter-Value, ValueForLetter).
