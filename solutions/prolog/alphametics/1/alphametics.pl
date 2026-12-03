solve(Equation, Solution) :-
    once((
        equation_addends_sum(Equation, Addends, Sum),
        terms_nonzerokeys([Sum | Addends], NonZeroKeys),
        maplist(pair_with(0), NonZeroKeys, ExcludedPairs),
        valid_pairs(Addends, Sum, ExcludedPairs, Solution)
    )).

equation_addends_sum(Equation, Addends, Sum) :-
    split_string(Equation, "==", " ", [Lhs|Rhs]), 
    split_string(Lhs, "+", " ", AddendStrings),
    maplist(string_chars, AddendStrings, Addends),
    last(Rhs, SumString),
    string_chars(SumString, Sum).

terms_nonzerokeys(Terms, NonZeroKeys) :-
    include(is_multidigit, Terms, MultidigitTerms),
    maplist(first_char, MultidigitTerms, LeadingChars),
    sort(LeadingChars, NonZeroKeys).

pair_with(Value, Key, Key-Value). 

is_multidigit(String) :- string_length(String, Length), Length > 1.

first_char(String, First) :- string_chars(String, [First|_]).

valid_pairs(Addends, Sum, ExcludedPairs, Pairs) :-
    max_length([Sum | Addends], PositionCount),
    LastPosition is PositionCount - 1,
    numlist(0, LastPosition, Positions),
    numlist(0, 9, PossibleValues),
    foldl(
        valid_pairs_for_position(Addends, Sum, ExcludedPairs), 
        Positions, 
        ([], PossibleValues, 0), 
        (Pairs, _, _)
    ).

max_length(Lists, MaxLength) :-
    maplist(length, Lists, Lengths),
    max_list(Lengths, MaxLength).

valid_pairs_for_position(Addends, Sum, ExcludedPairs, Position, (PairsIn, ValuesIn, CarryIn), (PairsOut, ValuesOut, CarryOut)) :-
    maplist(nth0_rev_or_space(Position), Addends, AddendsDigits),
    exclude(=(' '), AddendsDigits, CleanAddendsDigits),
    nth0_rev_or_space(Position, Sum, SumDigit),
    addends_sumdigit_pairs(CleanAddendsDigits, SumDigit, ExcludedPairs, PairsIn, ValuesIn, PairsOut, ValuesOut),
    do_arithmetic(PairsOut, CleanAddendsDigits, SumDigit, CarryIn, CarryOut).

nth0_rev_or_space(IndexFromEnd, List, Element) :-
    length(List, Length), 
    RevIndex is Length - IndexFromEnd, 
    RevIndex > 0,
    nth1(RevIndex, List, Element),
    !.
nth0_rev_or_space(_, _, ' ').

addends_sumdigit_pairs(Addends, SumDigit, ExcludedPairs, PairsIn, ValuesIn, PairsOut, ValuesOut) :-
    sort([SumDigit | Addends], Keys),
    pairs_keys_values(PairsIn, KeysIn, _),
    ord_subtract(Keys, KeysIn, NewKeys),
    key_value_permutation(NewKeys, ValuesIn, ExcludedPairs, NewPairs, ValuesOut),
    append(PairsIn, NewPairs, UnsortedPairsOut),
    sort(UnsortedPairsOut, PairsOut).

do_arithmetic(Pairs, Addends, SumDigit, CarryIn, CarryOut) :-
    maplist(letter_value(Pairs), Addends, AddendValues),
    letter_value(Pairs, SumDigit, SumDigitValue),
    sumlist(AddendValues, SumValue),
    SumDigitValue is (SumValue + CarryIn) mod 10,
    CarryOut is (SumValue + CarryIn) // 10.

key_value_permutation([], Values, _, [], Values).
key_value_permutation([KHead | KTail], ValuesIn, ExcludedPairs, [KHead-VHead | PTail], ValuesOut) :-
    select(VHead, ValuesIn, VTail),
    \+ member(KHead-VHead, ExcludedPairs),
    key_value_permutation(KTail, VTail, ExcludedPairs, PTail, ValuesOut).

letter_value(_, ' ', 0) :- !.
letter_value(ValueForLetter, Letter, Value) :-
    member(Letter-Value, ValueForLetter).
