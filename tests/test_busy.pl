:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(busy).

% p1 has enough hours but cannot teach two groups on friday morning
test(busy, [fail]) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g]), Students),
    Profs = [prof(p1,8), prof(p2,4), prof(p3,4)],
    Schedule = [
        group(1,morning,[a,b,c],[lesson(wednesday,p1),lesson(friday,p1)]),
        group(2,morning,[d,e,f,g],[lesson(monday,p2),lesson(friday,p1)])
    ],
    schedule(Students, Profs, Schedule).

:- end_tests(busy).
