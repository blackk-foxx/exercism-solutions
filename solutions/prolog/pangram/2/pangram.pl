pangram(Sentence) :-
    string_upper(Sentence, UppercaseSentence),
    string_chars(UppercaseSentence, SentenceChars),
    include(is_alpha, SentenceChars, SentenceLetters),
    sort(SentenceLetters, SentenceLetterSet),
    length(SentenceLetterSet, 26).
   