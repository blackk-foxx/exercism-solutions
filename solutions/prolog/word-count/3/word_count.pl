word_count(Sentence, Tally) :-
    string_chars(Sentence, Chars),
    phrase(words(Words), Chars),
    maplist(normalize, Words, NormalizedWords),
    msort(NormalizedWords, SortedWords),
    clumped(SortedWords, Tally).

normalize(Chars, String) :-
    string_chars(MixedCase, Chars),
    string_lower(MixedCase, String).

words([W | Ws]) --> optional_separator, word(W), separator, words(Ws), !. 
words([W]) --> word(W), optional_separator.

optional_separator --> separator_char, optional_separator, !.
optional_separator -->[].

separator --> separator_char, separator, !.
separator --> separator_char.

word([C, '\'' | Cs]) --> word_char(C), ['\''], word(Cs), !.
word([C | Cs]) --> word_char(C), word(Cs), !.
word([C]) --> word_char(C).

separator_char --> [C], { \+ is_alnum(C) }.

word_char(C) --> [C], { is_alnum(C) }.

is_alnum(C) :- is_alpha(C); is_digit(C).
