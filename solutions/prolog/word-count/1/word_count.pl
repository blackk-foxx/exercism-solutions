word_count(Sentence, Tally) :-
    string_lower(Sentence, LowercaseSentence),
    split_string(LowercaseSentence, " ,\n", "", Substrings),
    maplist(clean_string, Substrings, CleanSubstrings),
    exclude(is_empty, CleanSubstrings, Words),
    foldl(add_to_tally, Words, [], Tally).

clean_string(String, CleanString) :-
    string_chars(String, Chars),
    include(is_clean, Chars, CleanChars),
    remove_leading_apostrophe(CleanChars, PartiallyFilteredChars),
    remove_trailing_apostrophe(PartiallyFilteredChars, FilteredChars),
    string_chars(CleanString, FilteredChars).

is_empty(S) :- string_length(S, 0).

add_to_tally(Word, [], [Word-1]).
add_to_tally(Word, [Word-N | Rest], [Word-NPlusOne | Rest]) :-
    NPlusOne is N + 1, !.
add_to_tally(Word, [Head | Tail], [Head | Rest]) :-
    add_to_tally(Word, Tail, Rest).
    
is_clean(C) :- C == '\''; is_alpha(C); is_digit(C).

remove_leading_apostrophe(['\'' | Rest], Rest) :- !.
remove_leading_apostrophe(Chars, Chars).

remove_trailing_apostrophe(Chars, FilteredChars) :-
    reverse(Chars, RevChars),
    remove_leading_apostrophe(RevChars, RevFilteredChars),
    reverse(RevFilteredChars, FilteredChars).
