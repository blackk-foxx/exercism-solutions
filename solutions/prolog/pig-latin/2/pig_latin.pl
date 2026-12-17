:- use_module(library(dcg/basics)).

translate(English, PigLatin) :-
    split_string(English, " ", "", Words),
    maplist(translate_word, Words, PigLatinWords),
    atomics_to_string(PigLatinWords, " ", PigLatin).

translate_word(English, PigLatin) :-
    string_chars(English, EnglishChars),
    phrase(segments(Head, Tail), EnglishChars),
    phrase(pig_latin(Head, Tail), PigLatinChars),
    string_chars(PigLatin, PigLatinChars).

segments(Head, []) --> starts_with_vowel_or_xr_or_yt(Head), !.
segments(Head, Tail) --> optional_consonants_then_qu(Head), !, remainder(Tail).
segments(Head, Tail) --> some_consonants_then_y(Head), !, remainder(Tail).
segments(Head, Tail) --> some_consonants(Head), remainder(Tail).

starts_with_vowel_or_xr_or_yt([V | Rest]) --> vowel(V), remainder(Rest), !.
starts_with_vowel_or_xr_or_yt([x, r | Rest]) --> [x, r], remainder(Rest).
starts_with_vowel_or_xr_or_yt([y, t | Rest]) --> [y, t], remainder(Rest).

pig_latin(Head, Tail) --> chars(Tail), chars(Head), [a, y].

optional_consonants_then_qu([C | Cs]) --> 
    consonant(C), optional_consonants_then_qu(Cs), !.
optional_consonants_then_qu([q, u]) --> [q, u].

some_consonants_then_y([C | Cs]) --> 
    consonant_not_y(C), some_consonants_then_y(Cs), !.
some_consonants_then_y([C]) --> consonant_not_y(C).

some_consonants([C | Cs]) --> consonant(C), some_consonants(Cs), !.
some_consonants([C]) --> consonant(C).  

vowel(C) --> [C], { is_vowel(C) }.
consonant_not_y(C) --> [C], { \+ is_vowel(C), C \= 'y' }.
consonant(C) --> [C], { \+ is_vowel(C) }.

chars([C | Cs]) --> [C], chars(Cs), !.
chars([]) --> [].

is_vowel(Char) :- memberchk(Char, [a, e, i, o, u]).
