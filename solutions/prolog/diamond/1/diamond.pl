diamond(Letter, Rows) :-
    char_code(Letter, Code),
    diamond_rows(Code, CodeRows),
    maplist(codes_string, CodeRows, Rows).

codes_string(Codes, String) :- string_codes(String, Codes).

diamond_rows(EndingCode, Rows) :-
    diamond_partial(EndingCode, Partial),
    diamond_row(EndingCode, 0, Mid),
    mirror(Partial, [Mid], Rows).

diamond_partial(Code, Rows) :-
    Length is Code - 0'A,
    length(Rows, Length),
    foldl(accumulate_row, Rows, 0'A-Length, _).

accumulate_row(Row, Code-PadSize, NextCode-NextPadSize) :-
    diamond_row(Code, PadSize, Row),
    NextCode is Code + 1,
    NextPadSize is PadSize - 1.    

diamond_row(Code, PadSize, Row) :-
    spaces(PadSize, Padding),
    code_spaced(Code, RowCore),
    mirror(Padding, RowCore, Row).

code_spaced(0'A, [0'A]) :- !.
code_spaced(Code, Spaced) :-
    SpacingSize is (Code - 0'A) - 1,
    spaces(SpacingSize, Spacing),
    mirror([Code | Spacing], [0' ], Spaced).

mirror(List, Center, Mirrored) :-
    reverse(List, RevList),
    append([List, Center, RevList], Mirrored). 

spaces(N, Spaces) :-
    length(Spaces, N),
    maplist(=(0' ), Spaces).
