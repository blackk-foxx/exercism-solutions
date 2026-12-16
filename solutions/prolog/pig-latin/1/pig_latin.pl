translate(English, PigLatin) :-
    split_string(English, " ", "", Words),
    maplist(translate_word, Words, PigLatinWords),
    atomics_to_string(PigLatinWords, " ", PigLatin).

translate_word(English, PigLatin) :-
    string_chars(English, EnglishChars),
    translate_chars(EnglishChars, PigLatinChars),
    string_chars(PigLatin, PigLatinChars).

translate_chars(Chars, PigLatinChars) :-
    starts_with_vowel_or_xr_or_yt(Chars),
    pig_latinize(Chars, [], PigLatinChars),
    !.

translate_chars(Chars, PigLatinChars) :-
    take_some_consonants_without_y(Chars, Consonants, Tail),
    pig_latinize(Consonants, Tail, PigLatinChars),
    !.

translate_chars(Chars, PigLatinChars) :-
    take_consonants_with_qu(Chars, Consonants, Tail),
    pig_latinize(Consonants, Tail, PigLatinChars).

pig_latinize(Head, Tail, PigLatin) :-
    append([Tail, Head, [a, y]], PigLatin).

starts_with_vowel_or_xr_or_yt(Chars) :- 
    starts_with_vowel(Chars), !; Chars = [x, r | _], !; Chars = [y, t | _].

starts_with_vowel([FirstChar | _]) :- is_vowel(FirstChar).

is_vowel(Char) :- memberchk(Char, [a, e, i, o, u]).

take_consonants_with_qu([q, u | Rest], [q, u], Rest) :- !.
take_consonants_with_qu([FirstChar | Rest], [], [FirstChar | Rest]) :-
    is_vowel(FirstChar), !.
take_consonants_with_qu([FirstChar | Tail], [FirstChar | RemainingConsonants], Rest) :-
    take_consonants_with_qu(Tail, RemainingConsonants, Rest).

take_some_consonants_without_y([FirstChar, y | Rest], [FirstChar], [y | Rest]) :-
    \+ is_vowel(FirstChar).
take_some_consonants_without_y([FirstChar | Tail], [FirstChar | RemainingConsonants], Rest) :-
    \+ is_vowel(FirstChar),
    take_some_consonants_without_y(Tail, RemainingConsonants, Rest).
