:- encoding(utf8).
:- ensure_loaded('../src/main.pl').

:- begin_tests(groups).

% 14 students: eight morning and six evening. Three numbered groups are expected
test(groups) :-
    Students = [
        student(a,morning),
        student(b,morning),
        student(c,morning),
        student(d,morning),
        student(e,morning),
        student(f,morning),
        student(g,morning),
        student(h,morning),
        student(i,evening),
        student(j,evening),
        student(k,evening),
        student(l,evening),
        student(m,evening),
        student(n,evening)
    ],
    Profs = [prof(p1,8), prof(p2,4), prof(p3,4)],
    once(schedule(Students, Profs, Schedule)),
    Schedule = [
        group(1,morning,[a,b,c],_),
        group(2,morning,[d,e,f,g,h],_),
        group(3,evening,[i,j,k,l,m,n],_)
    ].

:- end_tests(groups).
