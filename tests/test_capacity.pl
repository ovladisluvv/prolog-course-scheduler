:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(capacity).

% 20 students need four groups. Loads of 6+6+4 hours allow their eight lessons.
% The professors must be allowed to share a group's weekly teaching load.
test(capacity) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g,h,i,j]), Morning),
    findall(student(Name,evening), member(Name,[k,l,m,n,o,p,q,r,s,t]), Evening),
    append(Morning,Evening,Students),
    Profs = [prof(p1,6), prof(p2,6), prof(p3,4)],
    Schedule = [
        group(1,morning,_,[lesson(monday,p1),lesson(wednesday,p1)]),
        group(2,morning,_,[lesson(tuesday,p1),lesson(thursday,p2)]),
        group(3,evening,_,[lesson(monday,p2),lesson(wednesday,p2)]),
        group(4,evening,_,[lesson(tuesday,p3),lesson(thursday,p3)])
    ],
    once(schedule(Students, Profs, Schedule)).

:- end_tests(capacity).
