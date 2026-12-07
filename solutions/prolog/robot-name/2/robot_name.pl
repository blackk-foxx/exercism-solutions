create_robot(Robot) :- Robot = robot(""), reset_name(Robot).

robot_name(robot(Name), Name).

reset_name(Robot) :-
    maplist(random_letter, [C1, C2]),
    maplist(random_digit, [C3, C4, C5]),
    string_codes(NewName, [C1, C2, C3, C4, C5]),
    setarg(1, Robot, NewName).

random_letter(C) :- random_between(0'A, 0'Z, C).

random_digit(C) :- random_between(0'0, 0'9, C).
