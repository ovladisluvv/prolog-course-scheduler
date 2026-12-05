:- encoding(utf8).
:- ensure_loaded('scheduler.pl').
:- ensure_loaded('printer.pl').

:- dynamic course_data/2.
:- dynamic current_schedule/1.

run :- run('data/data.pl').
run(File) :-
    retractall(course_data(_, _)),
    retractall(current_schedule(_)),
    read_data(File, Students, Profs),
    assertz(course_data(Students, Profs)),
    print_welcome.

read_data(File, Students, Profs) :-
    setup_call_cleanup(
        open(File, read, Stream, [encoding(utf8)]),
        read_records(Stream, Students, Profs),
        close(Stream)
    ).

read_records(Stream, Students, Profs) :-
    read(Stream, Term),
    (Term == end_of_file -> Students = [], Profs = []
    ; Term = student(Name, Time) -> Students = [student(Name, Time)|T_stud], read_records(Stream, T_stud, Profs)
    ; Term = prof(Name, Hours) -> Profs = [prof(Name, Hours)|T_prof], read_records(Stream, Students, T_prof)
    ; fail).

week :-
    course_data(Students, Profs),
    schedule(Students, Profs, Schedule),
    remember_schedule(Schedule),
    print_schedule(Schedule).
week :- print_no_schedule.

day(Day) :-
    week_days(Days),
    (member(Day, Days) -> get_schedule(Schedule), print_day(Day, Schedule)
    ; print_unknown_command).

groups :- get_schedule(Schedule), print_groups(Schedule).

save(File) :- get_schedule(Schedule), save_schedule(File, Schedule).

exit :- halt.

remember_schedule(Schedule) :-
    retractall(current_schedule(_)),
    assertz(current_schedule(Schedule)).

get_schedule(Schedule) :- current_schedule(Schedule), !.
get_schedule(Schedule) :-
    (course_data(Students, Profs), once(schedule(Students, Profs, Schedule)) -> remember_schedule(Schedule)
    ; print_no_schedule, fail).
