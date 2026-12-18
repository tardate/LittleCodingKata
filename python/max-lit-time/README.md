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

### Tests

I've setup some validation in [test_challenge.py](./test_challenge.py):

```sh
$ ./test_challenge.py
...
```

### Final Code

Final code is in [challenge.py](./challenge.py):

```python
```

## Credits and References

* [cassidoo's interview question of the week (2026-12-14)](https://cassidoo.co/newsletter/2026-12-13/)
* <https://en.wikipedia.org/wiki/Longest-processing-time-first_scheduling>
* [Integrated Production, Control Systems: Management, Analysis, and Design](https://www.goodreads.com/book/show/2193350.Integrated_Production_Control_Systems).
