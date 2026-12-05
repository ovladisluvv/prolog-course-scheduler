:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(load).

% Three two-hour lessons exceed p1's four-hour weekly limit, no solution is expected
test(load, [fail]) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g]), Students),
    Profs = [prof(p1,4), prof(p2,4), prof(p3,4)],
    Schedule = [
        group(1,morning,[a,b,c],[lesson(monday,p1),lesson(wednesday,p1)]),
        group(2,morning,[d,e,f,g],[lesson(tuesday,p1),lesson(thursday,p2)])
    ],
    schedule(Students, Profs, Schedule).

:- end_tests(load).
