:- encoding(utf8).
:- use_module(library(lists)).

% Each period has one two-hour lesson slot. Days are stored as text atoms
week_days([monday, tuesday, wednesday, thursday, friday, saturday, sunday]).
period(morning).
period(evening).

schedule(Stud, Profs, Schedule) :-
    findall(Name, member(student(Name, morning), Stud), Morning_names),
    findall(Name, member(student(Name, evening), Stud), Evening_names),
    sort(Morning_names, Morning),
    sort(Evening_names, Evening),
    sort(Profs, Profs_sorted),
    group_bounds(Morning, Min_morning, Max_morning),
    group_bounds(Evening, Min_evening, Max_evening),
    Min_groups is Min_morning + Min_evening,
    prof_capacity(Profs, Capacity),
    Max_groups is min(Max_morning + Max_evening, Capacity // 2),
    between(Min_groups, Max_groups, Groups_count),
    length(Groups, Groups_count),
    append(Morning_groups, Evening_groups, Groups),
    group_students(Morning, morning, 1, Morning_groups),
    length(Morning_groups, Morning_count),
    Num_next is Morning_count + 1,
    group_students(Evening, evening, Num_next, Evening_groups),
    place_groups(Groups, Profs_sorted, [], Schedule).

group_bounds(Names, Min, Max) :- length(Names, N), Min is (N + 6) // 7, Max is N // 3, Min =< Max.

% Capacity counts two-hour lessons
prof_capacity([], 0).
prof_capacity([prof(_, Hours)|T], C) :- prof_capacity(T, C_next), C is C_next + Hours // 2.

group_students([], _, _, []).
group_students(Names, Time, Num, [group(Num, Time, Group_mem)|T]) :-
    between(3, 7, Size),
    length(Group_mem, Size),
    append(Group_mem, Rest, Names),
    Num_next is Num + 1,
    group_students(Rest, Time, Num_next, T).

place_groups([], _, _, []).
place_groups([group(Num, Time, Group_mem)|Rest], Profs, Placed, [Group|Schedule]) :-
    day_pair(Day1, Day2),
    place_lesson(Day1, Time, Profs, Placed, Prof1),
    First_placed = [busy(Day1, Time, Prof1)|Placed],
    place_lesson(Day2, Time, Profs, First_placed, Prof2),
    Group = group(Num, Time, Group_mem, [lesson(Day1, Prof1), lesson(Day2, Prof2)]),
    place_groups(Rest, Profs, [busy(Day2, Time, Prof2)|First_placed], Schedule).

place_lesson(Day, Time, Profs, Placed, Prof) :-
    member(prof(Prof, Limit), Profs),
    prof_load(Prof, Placed, Hours),
    Hours + 2 =< Limit,
    not(member(busy(Day, Time, Prof), Placed)).

prof_load(_, [], 0).
prof_load(Prof1, [busy(_, _, Prof2)|T], Hours) :-
    prof_load(Prof1, T, T_hours),
    (Prof1 == Prof2 -> Hours is T_hours + 2; Hours = T_hours).

% Days follow the order of the week; swapping a pair does not add a solution.
day_pair(Day1, Day2) :-
    week_days(Days), append(_, [Day1|T], Days), member(Day2, T),
    not(next_day(Day1, Day2)), not(next_day(Day2, Day1)).

next_day(Day1, Day2) :- week_days(Days), append(_, [Day1, Day2|_], Days).
next_day(sunday, monday).
