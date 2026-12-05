:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(limits).

% Upper input bounds: 20 students and nine professors, evening is empty
% The first partition must have groups of six, seven and seven students
test(limits) :-
    findall(student(Name,morning), member(Name,[a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t]), Students),
    Profs = [
        prof(p1,16),
        prof(p2,4),
        prof(p3,4),
        prof(p4,4),
        prof(p5,4),
        prof(p6,4),
        prof(p7,4),
        prof(p8,4),
        prof(p9,4)
    ],
    once(schedule(Students, Profs, Schedule)),
    Schedule = [
        group(1,morning,[a,b,c,d,e,f],_),
        group(2,morning,[g,h,i,j,k,l,m],_),
        group(3,morning,[n,o,p,q,r,s,t],_)
    ].

:- end_tests(limits).
