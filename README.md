# Prolog-Course-Scheduler

## Language course scheduler for Prolog practicum CMC MSU 2026

A console application written in SWI-Prolog that builds weekly language course schedules from student applications and professor workloads. The program forms groups, assigns a professor to each lesson and lets you explore alternative schedules through an interactive Prolog session

## Features

- **Automatic grouping**: Students are divided into numbered groups of 3-7 people, according to their preferred period (morning or evening)
- **Weekly lessons**: Each group has 2 two-hour lessons on different, nonadjacent days. A group's lessons may be taught by the same professor or by two different professors
- **Alternative schedules**: Use Prolog backtracking to request another arrangement of groups, days and professors
- **Console views**: Display the whole week, a selected day or group membership with the professors assigned to each lesson
- **Saving results**: Write the selected schedule to a UTF-8 Prolog file and load it later without repeating the search

If no valid schedule exists, the program prints a special message

### Explore schedules

Enter commands at the Prolog prompt, ending each command with a full stop:

- **week.** - generate and display a weekly schedule, followed by group membership
- **day(monday).** - display lessons on the specified day
- **groups.** - display group members and the professor assigned to each lesson
- **save('schedule_saved.pl').** - save the selected schedule to a file
- **exit.** - close the Prolog session

After **week.** displays a solution:

- Type **;** to request the next alternative
- Press **Enter** to accept the current alternative and return to **?-**

Commands **day(...)**, **groups.** and **save(...)** use the last displayed schedule. If you call one before **week.**, it selects the first valid schedule


## Project Structure

**data.pl** - sample input: 20 students and 4 professors
**scheduler.pl** - group formation and scheduling
**printer.pl** - console views and saving schedules
**main.pl** - entry point, data loading and session commands
**run_tests.pl** - loads all 9 independent test files
**test_*.pl** - scheduling and constraint tests

## Requirements
To run the project you need:
- SWI-Prolog 9.x, with swipl available in PATH
- An interactive console with UTF-8 support

No build step or third-party dependencies are required

## How to Run

### Option 1 - Build from source

1. Clone the repository:
```bash
git clone https://github.com/ovladisluvv/prolog-course-scheduler.git
cd prolog-course-scheduler
```

2. Run this command in your console:
```bash
swipl -q -s src/main.pl -g run
```

3. To use your own input file:
```bash
swipl -q -s src/main.pl -g "run('data/my_data.pl')"
```

## Input Data

Input files contain UTF-8 Prolog facts in any order:

- **student(Surname, Period).** - student application. Period is **morning** or **evening**
- **prof(Surname, MaxHours).** - professor's maximum weekly workload in hours

The assignment assumes 7-20 student applications, 3-9 professors and integer professor workload limits of 4-16 hours. A workload is an upper limit, so a professor may receive fewer hours or no lessons

Surnames must be nonempty Prolog atoms, unique within the student list and within the professor list

## Tests

To run all 9 tests from the project directory write in your console:
```bash
swipl -q -s tests/run_tests.pl -g run_tests -t halt
```

To run a single test independently write in your console:
```bash
swipl -q -s tests/test_groups.pl -g run_tests -t halt
```

- [test_groups.pl](tests/test_groups.pl) - group membership, periods and numbering
- [test_limits.pl](tests/test_limits.pl) - upper input bounds: 20 students and 9 professors
- [test_profs.pl](tests/test_profs.pl) - different professors for a group's two lessons
- [test_load.pl](tests/test_load.pl) - rejection of assignments exceeding a professor's workload|
- [test_busy.pl](tests/test_busy.pl) - rejection of simultaneous lessons for the same professor
- [test_slots.pl](tests/test_slots.pl) one professor working in both periods on the same day
- [test_parallel.pl](tests/test_parallel.pl)- simultaneous lessons taught by different professors
- [test_capacity.pl](tests/test_capacity.pl) - sharing a group's weekly teaching hours between professors
- [test_variants.pl](tests/test_variants.pl) - ordered alternatives and schedules with more groups

## Licence

The source code of Prolog-Course-Scheduler is distributed under the MIT License - see [LICENSE](LICENSE)

## Credit
Vladislav Ogai ([ovladisluvv](https://github.com/ovladisluvv)), 2026
