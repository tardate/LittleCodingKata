# #xxx maxLitTime

Using python to keep the lights on: cassidoo's interview question of the week (2026-12-14).

## Notes

The [interview question of the week (2026-12-14)](https://cassidoo.co/newsletter/2026-12-13/):

> Given n lanterns and batteries with different lifetimes in minutes, return the maximum number of whole minutes you can keep all the lanterns lit at once. Each lantern needs one battery; you can swap batteries instantly between lanterns, and any unused charge remains available.
>
> Examples:
>
> ```ts
> > maxLitTime(2, [3, 3, 3]);
> > 4
>
> > maxLitTime(3, [10, 10, 3, 5]);
> > 8
>
> > maxLitTime(2, [100, 1, 1]);
> > 2
>
> > maxLitTime(3, [100, 100]);
> > 0
> ```

### Thinking about the Problem

This looks very much like another queuing problem: we want to queue up the batteries such that we keep as many lanterns on as possible (aka "machines not idle").

Scheduling the batteries by greatest charge (aka [LPT - Longest Processing Time](https://en.wikipedia.org/wiki/Longest-processing-time-first_scheduling)) should be optimal,
as it saves the smaller batteries to act as "filler" to top off the lanterns that go out early.
This should smooth out the charge so all lanterns remain on as long as possible.

### Initial Solution

Let's try with a basic LPT implementation:

```python
def maxLitTime(lanterns, batteries):
    sorted_batteries = sorted(batteries, reverse=True)
    light_charges = [0] * lanterns
    battery_assignments = [[] for _ in range(lanterns)]

    for duration in sorted_batteries:
        on_the_blink = light_charges.index(min(light_charges))
        battery_assignments[on_the_blink].append(duration)
        light_charges[on_the_blink] += duration

    return min(light_charges)
```

Let's try that:

```sh
$ ./challenge.py
Usage: challenge.py <no-of-lanterns> '<csv-batteries>'
$ ./challenge.py 2 '[3, 3, 3]'
# Given:
# * lanterns: 2
# * batteries: [3, 3, 3]
# Result:
3
$ ./challenge.py 3 '[10, 10, 3, 5]' 2> /dev/null
8
$ ./challenge.py 2 '[100, 1, 1]' 2> /dev/null
2
$ ./challenge.py 3 '[100, 100]' 2> /dev/null
0
```

Almost, but no cigar!
The algorithm does not consider swapping a partially charged battery between lanterns, even though the question makes it clear that this is allowed.

Hence it gets the case with 3x3hr batteries on 2 lanterns wrong: it predicts 3 minutes, not 4.

We can keep the 2 lanterns on for 4 minutes by getting clever like this:

| minute | Battery 1 | Battery 2 | Battery 3 |
|--------|-----------|-----------|-----------|
| 1      | Lamp 1    | Lamp 2    | -         |
| 2      | Lamp 1    | Lamp 2    | -         |
| 3      | -         | Lamp 2    | Lamp 1    |
| 4      | Lamp 1    | x         | Lamp 2    |
| 5      | x         | x         | Lamp 2    |

### Revised Solution

Let's reconsider. We can swap batteries around, as long as we have enough batteries for all lanterns.

If the largest battery has a lifetime greater than the average charge available per lantern, we can dedicate it to one lantern and use the batteries to power the remainder.

Once the largest remaining battery is less than or equal to the average charge available per lantern,
the remaining batteries can be swapped around to use all their charge.

Here's an implementation:

```python
def maxLitTime(lanterns, batteries):
    if len(batteries) < lanterns:
        return 0

    batteries.sort()
    total_charge = sum(batteries)

    while batteries[-1] > total_charge // lanterns:
        total_charge -= batteries.pop()
        lanterns -= 1

    return total_charge // lanterns
```

And that's now giving correct results for the given examples:

```sh
$ ./challenge.py 2 '[3, 3, 3]' 2> /dev/null
4
$ ./challenge.py 3 '[10, 10, 3, 5]' 2> /dev/null
8
$ ./challenge.py 2 '[100, 1, 1]' 2> /dev/null
2
$ ./challenge.py 3 '[100, 100]' 2> /dev/null
0
```

### Tests

I've setup some validation in [test_challenge.py](./test_challenge.py):

```sh
$ ./test_challenge.py
....x...
----------------------------------------------------------------------
Ran 8 tests in 0.000s

OK (expected failures=1)
```

### Final Code

Final code is in [challenge.py](./challenge.py):

```python
#! /usr/bin/env python
from sys import argv
from sys import stderr
import json


def maxLitTimeLPT(lanterns, batteries):
    sorted_batteries = sorted(batteries, reverse=True)
    light_charges = [0] * lanterns
    battery_assignments = [[] for _ in range(lanterns)]

    for duration in sorted_batteries:
        on_the_blink = light_charges.index(min(light_charges))
        battery_assignments[on_the_blink].append(duration)
        light_charges[on_the_blink] += duration

    return min(light_charges)

def maxLitTime(lanterns, batteries):
    if len(batteries) < lanterns:
        return 0

    batteries.sort()
    total_charge = sum(batteries)

    while batteries[-1] > total_charge // lanterns:
        total_charge -= batteries.pop()
        lanterns -= 1

    return total_charge // lanterns

if __name__ == '__main__':
    if len(argv) == 3:
        lanterns = int(argv[1])
        batteries = json.loads(argv[2])
        print("# Given:", file=stderr)
        print("# * lanterns:", lanterns, file=stderr)
        print("# * batteries:", batteries, file=stderr)
        print("# Result:", file=stderr)
        print(maxLitTime(lanterns, batteries))
    else:
        print("Usage: challenge.py <no-of-lanterns> '<csv-batteries>'", file=stderr)
```

## Credits and References

* [cassidoo's interview question of the week (2026-12-14)](https://cassidoo.co/newsletter/2026-12-13/)
* <https://en.wikipedia.org/wiki/Longest-processing-time-first_scheduling>
* [Integrated Production, Control Systems: Management, Analysis, and Design](https://www.goodreads.com/book/show/2193350.Integrated_Production_Control_Systems).
