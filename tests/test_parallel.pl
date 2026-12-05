:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(parallel).

% Two professors may teach different groups. Both lessons of each group may be assigned to the same professor
test(parallel) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g]), Students),
    Profs = [prof(p1,4), prof(p2,4), prof(p3,4)],
    Schedule = [
        group(1,morning,[a,b,c],[lesson(monday,p1),lesson(wednesday,p1)]),
        group(2,morning,[d,e,f,g],[lesson(monday,p2),lesson(wednesday,p2)])
    ],
    once(schedule(Students, Profs, Schedule)).

:- end_tests(parallel).
