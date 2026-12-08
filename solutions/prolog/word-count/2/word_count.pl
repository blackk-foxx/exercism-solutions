word_count(Sentence, Tally) :-
    string_lower(Sentence, LowercaseSentence),
    split_string(LowercaseSentence, " ,\n", "", Substrings),
    maplist(clean_string, Substrings, CleanSubstrings),
    exclude(is_empty, CleanSubstrings, Words),
    msort(Words, SortedWords),
    clumped(SortedWords, Tally).

clean_string(String, CleanString) :-
    string_chars(String, Chars),
    include(is_clean, Chars, CleanChars),
    remove_leading_and_trailing_apostrophe(CleanChars, FilteredChars),
    string_chars(CleanString, FilteredChars).

is_empty(S) :- string_length(S, 0).

is_clean(C) :- C == '\''; is_alpha(C); is_digit(C).

remove_leading_and_trailing_apostrophe(['\'' | Tail], Rest) :- 
    remove_leading_and_trailing_apostrophe(Tail, Rest), !.
remove_leading_and_trailing_apostrophe(Chars, Rest) :-
    append(Head, ['\''], Chars), 
    remove_leading_and_trailing_apostrophe(Head, Rest), !.
remove_leading_and_trailing_apostrophe(Chars, Chars).
