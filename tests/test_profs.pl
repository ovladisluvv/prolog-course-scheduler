:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(profs).

% Seven students form one group, its lessons may have different professors
test(profs) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g]), Students),
    Profs = [prof(p1,4), prof(p2,4), prof(p3,4)],
    Schedule = [group(1,morning,[a,b,c,d,e,f,g], [lesson(monday,p1),lesson(wednesday,p2)])],
    once(schedule(Students, Profs, Schedule)).

:- end_tests(profs).
