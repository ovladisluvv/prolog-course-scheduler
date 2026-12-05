:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(slots).

% The same professor may teach morning and evening lessons on the same day.
% Four lessons total eight hours, exactly p1's weekly limit.
test(slots) :-
    Students = [
        student(a,morning),
        student(b,morning),
        student(c,morning),
        student(d,evening),
        student(e,evening),
        student(f,evening),
        student(g,evening)
    ],
    Profs = [prof(p1,8), prof(p2,4), prof(p3,4)],
    Schedule = [
        group(1,morning,[a,b,c],[lesson(monday,p1),lesson(wednesday,p1)]),
        group(2,evening,[d,e,f,g],[lesson(monday,p1),lesson(wednesday,p1)])
    ],
    once(schedule(Students, Profs, Schedule)).

:- end_tests(slots).
