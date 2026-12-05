:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- use_module(library(solution_sequences)).

:- begin_tests(variants).

% Alternatives are ordered, backtracking changes professors and reaches larger group counts
test(variants) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g]), Students),
    Profs = [prof(p1,8), prof(p2,4), prof(p3,4)],
    once(findnsols(2,S,schedule(Students,Profs,S),[First,Second])),
    First = [group(1,morning,[a,b,c,d,e,f,g],[lesson(monday,p1),lesson(wednesday,p1)])],
    Second = [group(1,morning,[a,b,c,d,e,f,g],[lesson(monday,p1),lesson(wednesday,p2)])],
    once((schedule(Students,Profs,TwoGroups),length(TwoGroups,2))).

:- end_tests(variants).
