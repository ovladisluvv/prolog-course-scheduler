:- encoding(utf8).
:- ensure_loaded('scheduler.pl').

day_label(monday, "Понедельник").
day_label(tuesday, "Вторник").
day_label(wednesday, "Среда").
day_label(thursday, "Четверг").
day_label(friday, "Пятница").
day_label(saturday, "Суббота").
day_label(sunday, "Воскресенье").
period_label(morning, "Утро").
period_label(evening, "Вечер").

save_schedule(File, Schedule) :-
    setup_call_cleanup(
        open(File, write, Stream, [encoding(utf8)]),
        (writeq(Stream, saved_schedule(Schedule)), writeln(Stream, '.')),
        close(Stream)
    ),
    writeln('Расписание сохранено').

print_week(Schedule) :- week_days(Days), print_days(Days, Schedule).

print_days([], _).
print_days([Day|T], Schedule) :- print_day(Day, Schedule), print_days(T, Schedule).

print_day(Day, Schedule) :-
    week_days(Days),
    (member(Day, Days) ->
        day_label(Day, Label), nl, writeln(Label),
        findall(
            lesson(Time, Num, Prof),
            (period(Time), member(group(Num, Time, _, GroupLessons), Schedule),
            member(lesson(Day, Prof), GroupLessons)),
            Lessons
        ),
        (Lessons = [] -> writeln('  Занятий нет'); print_lessons(Lessons))
    ).

print_lessons([]).
print_lessons([lesson(Time, Num, Prof)|T]) :-
    period_label(Time, Label),
    write('  '),
    write(Label),
    write(': группа '),
    write(Num),
    write(', преподаватель '),
    writeln(Prof),
    print_lessons(T).

print_groups([]).
print_groups([group(Num, Time, Students, Lessons)|T]) :-
    period_label(Time, Label),
    nl,
    write('Группа '),
    write(Num),
    write(' ('),
    write(Label),
    writeln(')'),
    write('  Студенты: '),
    writeln(Students),
    print_group_lessons(Lessons),
    print_groups(T).

print_group_lessons([]).
print_group_lessons([lesson(Day, Prof)|T]) :-
    day_label(Day, Label),
    write('  '),
    write(Label),
    write(': преподаватель '),
    writeln(Prof),
    print_group_lessons(T).

print_commands :-
    nl,
    writeln('Команды (в конце каждой команды вводите точку):'),
    writeln('  week. - просмотр вариантов расписания на неделю'),
    writeln('  day(monday). - расписание на указанный день'),
    writeln('  groups. - составы групп и преподаватели'),
    writeln('  save(\'schedule_saved.pl\'). - сохранить расписание'),
    writeln('  exit. - выход'),
    nl,
    writeln('При просмотре вариантов: ; - следующий вариант, Enter - выбрать текущий'),
    writeln('После выбора варианта можно ввести другую команду').

print_welcome :-
    writeln('Добро пожаловать в планировщик курсов!'),
    print_commands.

print_schedule(Schedule) :-
    nl,
    writeln('Найден вариант расписания'),
    print_week(Schedule),
    print_groups(Schedule).

print_no_schedule :- writeln('Невозможно составить расписание, т.к. нет допустимых вариантов').

print_unknown_command :- writeln('Неизвестная команда. Введите одну из следующих команд:'), print_commands.
